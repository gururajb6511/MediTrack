
/*
    Medical Report Analyser
    Frontend JavaScript

    FastAPI backend URL
*/
const API_URL = "http://127.0.0.1:8000";


// --------------------------------------
// SECTION NAVIGATION
// --------------------------------------

function showSection(sectionName) {

    const sections = document.querySelectorAll(".section");

    sections.forEach(section => {
        section.classList.remove("active-section");
    });

    document.getElementById(sectionName)
        .classList.add("active-section");


    const links = document.querySelectorAll(".nav-link");

    links.forEach(link => {
        link.classList.remove("active");
    });


    links.forEach(link => {

        if (link.getAttribute("onclick")
            ?.includes(sectionName)) {

            link.classList.add("active");
        }

    });


    const titles = {
        dashboard: "Dashboard",
        patients: "Patients",
        reports: "Medical Reports",
        tests: "Test Results"
    };

    document.getElementById("page-title").textContent =
        titles[sectionName];
}


// --------------------------------------
// SEARCH PATIENT
// --------------------------------------

async function searchPatient() {

    const patientId =
        document.getElementById("patientId").value;

    const result =
        document.getElementById("patientResult");


    if (!patientId) {

        result.innerHTML = `
            <div class="empty-state">
                <span>⚠️</span>
                <h3>Enter Patient ID</h3>
                <p>Please enter a valid Patient ID.</p>
            </div>
        `;

        return;
    }


    /*
        This API will be created in FastAPI.

        Example:

        GET /patients/101
    */


    try {

        const response =
            await fetch(`${API_URL}/patients/${patientId}`);


        if (!response.ok) {

            throw new Error("Patient not found");

        }


        const patient = await response.json();


        displayPatient(patient);

    }

    catch (error) {

        /*
            Temporary demo data.

            Remove this section after
            FastAPI connection is working.
        */

        displayDemoPatient(patientId);

    }

}


// --------------------------------------
// DISPLAY PATIENT
// --------------------------------------

function displayPatient(patient) {

    const result =
        document.getElementById("patientResult");


    result.innerHTML = `

        <div class="patient-card">

            <div class="patient-header">

                <div class="patient-avatar">
                    👤
                </div>

                <div>

                    <h3>${patient.Name}</h3>

                    <span>
                        Patient ID: ${patient.PatientID}
                    </span>

                </div>

            </div>


            <div class="patient-details">

                <div class="detail">

                    <label>Date of Birth</label>

                    <strong>
                        ${patient.DOB}
                    </strong>

                </div>


                <div class="detail">

                    <label>Gender</label>

                    <strong>
                        ${patient.Gender}
                    </strong>

                </div>


                <div class="detail">

                    <label>Phone</label>

                    <strong>
                        ${patient.PhoneNo}
                    </strong>

                </div>


                <div class="detail">

                    <label>Patient ID</label>

                    <strong>
                        ${patient.PatientID}
                    </strong>

                </div>

            </div>

        </div>

    `;
}


// --------------------------------------
// DEMO PATIENT
// --------------------------------------

function displayDemoPatient(id) {

    /*
        Temporary data only.

        This allows you to demonstrate
        the frontend before backend
        connection is completed.
    */

    const demoPatients = {

        101: {
            PatientID: 101,
            Name: "Rahul Sharma",
            DOB: "2001-05-12",
            Gender: "Male",
            PhoneNo: "9876543210"
        },

        102: {
            PatientID: 102,
            Name: "Priya Rao",
            DOB: "1999-08-21",
            Gender: "Female",
            PhoneNo: "9876543211"
        }

    };


    if (demoPatients[id]) {

        displayPatient(demoPatients[id]);

    }

    else {

        document.getElementById("patientResult").innerHTML = `

            <div class="empty-state">

                <span>❌</span>

                <h3>Patient Not Found</h3>

                <p>
                    No patient found with ID ${id}.
                </p>

            </div>

        `;

    }

}


// --------------------------------------
// LOAD REPORTS
// --------------------------------------

async function loadReports() {

    const table =
        document.getElementById("reportsTable");


    table.innerHTML = `

        <tr>
            <td colspan="5" class="loading">
                Loading reports...
            </td>
        </tr>

    `;


    try {

        const response =
            await fetch(`${API_URL}/reports`);


        if (!response.ok) {

            throw new Error("Unable to load reports");

        }


        const reports =
            await response.json();


        displayReports(reports);

    }

    catch (error) {

        table.innerHTML = `

            <tr>
                <td colspan="5" class="loading">
                    Backend connection required
                </td>
            </tr>

        `;

    }

}


// --------------------------------------
// DISPLAY REPORTS
// --------------------------------------

function displayReports(reports) {

    const table =
        document.getElementById("reportsTable");


    table.innerHTML = "";


    reports.forEach(report => {

        const row = document.createElement("tr");


        row.innerHTML = `

            <td>${report.ReportID}</td>

            <td>${report.PatientName}</td>

            <td>${report.DoctorName}</td>

            <td>${report.ReportDate}</td>

            <td>${report.ReportType}</td>

        `;


        table.appendChild(row);

    });

}


// --------------------------------------
// LOAD TEST RESULTS
// --------------------------------------

async function loadTests() {

    const table =
        document.getElementById("testsTable");


    table.innerHTML = `

        <tr>
            <td colspan="6" class="loading">
                Loading test results...
            </td>
        </tr>

    `;


    try {

        const response =
            await fetch(`${API_URL}/test-results`);


        if (!response.ok) {

            throw new Error("Unable to load tests");

        }


        const tests =
            await response.json();


        displayTests(tests);

    }

    catch (error) {

        table.innerHTML = `

            <tr>
                <td colspan="6" class="loading">
                    Backend connection required
                </td>
            </tr>

        `;

    }

}


// --------------------------------------
// DISPLAY TEST RESULTS
// --------------------------------------

function displayTests(tests) {

    const table =
        document.getElementById("testsTable");


    table.innerHTML = "";


    tests.forEach(test => {

        const row =
            document.createElement("tr");


        const status =
            test.IsAbnormal
                ? `<span class="status abnormal">ABNORMAL</span>`
                : `<span class="status normal">NORMAL</span>`;


        row.innerHTML = `

            <td>${test.PatientName}</td>

            <td>${test.TestName}</td>

            <td>${test.ResultValue}</td>

            <td>${test.Unit}</td>

            <td>${test.NormalRange}</td>

            <td>${status}</td>

        `;


        table.appendChild(row);

    });

}


// --------------------------------------
// DASHBOARD STATISTICS
// --------------------------------------

async function loadStatistics() {

    try {

        const response =
            await fetch(`${API_URL}/statistics`);


        if (!response.ok) {

            throw new Error("Statistics unavailable");

        }


        const data =
            await response.json();


        document.getElementById("patientCount")
            .textContent = data.patients;

        document.getElementById("doctorCount")
            .textContent = data.doctors;

        document.getElementById("reportCount")
            .textContent = data.reports;

        document.getElementById("abnormalCount")
            .textContent = data.abnormal;

    }

    catch (error) {

        /*
            Default values from our database
            until backend is connected.
        */

        document.getElementById("patientCount")
            .textContent = "10";

        document.getElementById("doctorCount")
            .textContent = "4";

        document.getElementById("reportCount")
            .textContent = "19";

    }

}


// --------------------------------------
// INITIALIZE
// --------------------------------------

document.addEventListener("DOMContentLoaded", () => {

    loadStatistics();

});
```
