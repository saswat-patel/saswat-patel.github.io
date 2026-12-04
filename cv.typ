// ====================================================================
//  SASWAT PATEL - CV (Typst source)
//
//  HOW TO EDIT
//  1. Go to https://typst.app (free), create a project, upload this file.
//     The PDF preview updates as you type. Download it with the export
//     button and save it as  Saswat_Patel_CV.pdf
//  2. Change only the text inside "quotes" and after the dashes (-).
//  3. A line starting with "-" is a bullet point. Add or delete freely.
//  4. To add a job, copy a whole  #entry(...)[ ... ]  block and edit it.
//  5. Three characters need a backslash in running text:
//     write \# for #,  \$ for $  and  \* for *.
// ====================================================================

// ---------- SETTINGS (safe to change) -------------------------------
#let name      = "Saswat Patel"
#let location  = "Bhubaneswar, Odisha"
#let email     = "patel.saswat02@gmail.com"
#let linkedin  = "linkedin.com/in/saswat-patel"
#let phone     = "+91 7205818871"

// The website copy of the CV is public. Keep this "false" for the PDF
// you upload to GitHub, and switch to "true" for the PDF you send to
// recruiters directly.
#let show-phone = false

#let accent = rgb("#1f4e79")      // heading colour
// --------------------------------------------------------------------


// ---------- LAYOUT (no need to touch) -------------------------------
#set document(title: name + " - CV", author: name)
#set page(paper: "a4", margin: (x: 1.6cm, top: 1.4cm, bottom: 1.4cm))
#set text(font: "Libertinus Serif", size: 10.3pt, lang: "en", hyphenate: false)
#set par(justify: true, leading: 0.56em, spacing: 0.6em)
#set list(indent: 0.3em, body-indent: 0.5em, spacing: 0.52em, marker: [•])
#show link: set text(fill: accent)

#let section(title) = {
  v(0.5em)
  block(width: 100%, below: 0.6em, sticky: true,
    stroke: (bottom: 0.6pt + accent), inset: (bottom: 0.35em),
    text(size: 10.6pt, weight: "bold", fill: accent, tracking: 0.06em, upper(title)))
}

// One job / internship / project.  `tag` is optional (e.g. "Live Project").
#let entry(role: "", org: "", place: "", dates: "", tag: none, body) = {
  block(breakable: true, above: 0.75em, below: 0.6em)[
    #block(sticky: true, below: 0.5em)[
      #grid(
        columns: (1fr, auto),
        row-gutter: 0.42em,
        [*#role*#if tag != none [ #text(style: "italic")[ · #tag]]],
        align(right, text(style: "italic", dates)),
        [#org#if place != "" [, #place]], [],
      )
    ]
    #body
  ]
}

// A research project: title on the left, date on the right.
#let project(title: "", kind: "", dates: "", body) = {
  block(breakable: true, above: 0.75em, below: 0.6em)[
    #block(sticky: true, below: 0.5em)[
      #grid(
        columns: (1fr, auto), column-gutter: 1em,
        [*#kind:* #text(style: "italic", title)],
        align(right, text(style: "italic", dates)),
      )
    ]
    #body
  ]
}
// --------------------------------------------------------------------


// ====================================================================
//  CONTENT STARTS HERE
// ====================================================================

#align(center)[
  #text(size: 21pt, weight: "bold", fill: accent, tracking: 0.05em, upper(name))
  #v(-0.9em)
  #location
  #if show-phone [ | #phone]
  | #link("mailto:" + email)[#email]
  | #link("https://www." + linkedin)[#linkedin]
]

#section("Professional Summary")

Business development professional with over 18 months of field and
tender-based sales experience in cloud and IT infrastructure, selling to
government departments and PSUs in Odisha. Managed 60+ bids, 20+ of which
reached the final proposal stage, alongside 22–25 customer visits a month.
Seeking a customer-facing business development role in cloud and software.


#section("Work Experience")

#entry(
  role: "Business Development Specialist",
  org: "Cyfuture India Pvt. Ltd.",
  place: "Bhubaneswar",
  dates: "May 2025 – Present",
)[
  - Pitch cloud servers, storage, backup/DR and GPU cloud to government
    departments and PSUs across Odisha, building each proposal around the
    department's existing IT setup and actual requirement.
  - Review 60+ government RFPs and GeM tenders for eligibility, technical
    specifications, commercial terms and compliance, and manage the bid
    submissions, about Rs 5 crore in combined value.
  - Track every submission and work with head office to resolve any
    deviation the customer raises; 20+ bids worth over Rs 2 crore were
    shortlisted for the final proposal stage.
  - Make 22–25 field visits a month to government departments and PSUs to
    understand IT requirements and identify cloud and infrastructure
    opportunities.
  - Built a contact network across 12 public-sector organisations in Odisha,
    mapping decision-makers and department contacts for follow-up and
    future leads.
  - Prepare pre-bid queries, track tender updates and coordinate documents
    with internal teams for compliant bid submissions.
  - Explore consortium and subcontracting partnerships with Odisha-based
    companies; log and follow up open leads in the in-house CRM.
]


#section("Internships and Live Projects")

#entry(
  role: "Marketing Intern",
  org: "Grant Thornton Bharat LLP",
  place: "Bhubaneswar",
  dates: "Apr 2024 – Jun 2024",
)[
  - Synthesised qualitative research under the Business Excellence Program
    to support the drafting of Odisha Mining Corporation's (OMC) purpose,
    vision, mission and values (PVMV) statements.
  - Built dashboards for employee and customer perception surveys (250+
    respondents each) and presented the findings to senior management using
    the EFQM framework.
  - Benchmarked OMC against competitors by evaluating 10+ PVMV documents.
  - Gathered PVMV awareness responses from 40+ senior officials and 100+
    supervisors and managers through a closed conference activity and
    teaching sessions; only 45% of senior officials could explain the
    statements, revealing an awareness gap across levels.
  - Ran sentiment analysis on 250+ customer comments on social media; 86.7%
    were positive towards OMC.
]

#entry(
  role: "Management Intern",
  tag: "Live Project",
  org: "Grant Thornton Bharat LLP",
  place: "Bhubaneswar",
  dates: "Jan 2024 – Mar 2024",
)[
  - Evaluated the competitive landscape of the mining industry and identified
    the key metrics for improving the client's market positioning.
  - Ran SWOT, PESTEL and financial analysis for the client, benchmarking it
    against 6+ competitors and reviewing 10+ financial and CSR reports from
    the previous three years.
]

#entry(
  role: "Sales Intern",
  tag: "Live Project",
  org: "The Outlook Group",
  place: "Bhubaneswar",
  dates: "Aug 2023 – Oct 2023",
)[
  - Researched prospects and matched each to the most suitable Outlook
    magazine subscription.
  - Made 120+ cold calls and follow-ups at a 10% conversion rate (about 12
    customers), meeting the Rs 10,000 sales target within two months.
  - Contributed 10+ ideas in team brainstorming sessions.
]


#section("Education")

#grid(
  columns: (auto, 1fr, auto, auto),
  column-gutter: 1.1em, row-gutter: 0.62em,
  [*PGDM*], [International Management Institute (IMI), Bhubaneswar], [2023–2025], [8.54 CGPA (88.32%)],
  [*BBA (Marketing)*], [XIM University, Bhubaneswar], [2020–2023], [9.06 CGPA (85.6%)],
  [*Class XII (CBSE)*], [Seven Hills Residential School], [2019–2020], [90.4%],
  [*Class X (CBSE)*], [Seven Hills Residential School], [2017–2018], [93.4%],
)


#section("Research")

#project(
  kind: "Capstone",
  title: "Impact of 'Webrooming' on 'Revenge Buying' in the Apparel Industry",
  dates: "Mar 2025",
)[
  - Studied how webrooming (researching online, then buying in-store) leads
    to revenge buying in apparel, using two models: consumer expectations
    and in-store experience, and emotional and psychological reactions.
  - Collected 250 survey responses (Google Forms, convenience sampling),
    applied bootstrap resampling (500 observations) and ran ordinal logistic
    regression in SPSS (Nagelkerke R² 0.346 and 0.368).
  - Found that smart-shopping perception, in-store staffing disappointment,
    hedonic motivation, product-evaluation difficulty and distrust of online
    returns drive revenge buying; recommended that retailers keep online and
    in-store experiences consistent and improve in-store service.
]

#project(
  kind: "Summer Internship Project",
  title: "Differentiating a Mining Company from Competitors through PVMV Analysis",
  dates: "Aug 2024",
)[
  - Studied how companies express their purpose, vision, mission and values
    (PVMV), in support of the Business Excellence Program that Grant Thornton
    was running for Odisha Mining Corporation (OMC).
  - Compared the PVMV statements of the top 50 companies each from the
    Fortune 500 and the NSE 100, and analysed primary data from a focus group
    session with two groups of 20–25 senior executives, using KH Coder,
    co-occurrence networks and Jaccard coefficients.
  - Identified a 'Customer–Health–Training' theme for OMC's Purpose;
    operational excellence, optimised solution delivery and greener energy
    for its Vision; and socio-economic development for its Mission.
    Recommended Integrity, Sustainability, Innovation, Teamwork and
    Transparency as its top five values.
]


#section("Skills")

#grid(
  columns: (auto, 1fr),
  column-gutter: 1em, row-gutter: 0.62em,
  [*Sales*], [Business Development, Field Sales, Lead and Pipeline Management,
    Key Account Management, Stakeholder Management, Tender and RFP Management,
    Bid and Proposal Coordination, Market Research and Intelligence],
  [*Domain*], [Cloud and IT Infrastructure Sales, Government Sales (GeM),
    Cloud Servers, Storage, Backup/DR, GPU Cloud],
  [*Tools*], [In-house CRM and ERP, Advanced Excel, PowerPoint, Power BI,
    Tableau, SPSS, KH Coder],
  [*Languages*], [English, Hindi, Odia (all fluent)],
)


#section("Certifications")

- Lean Six Sigma Green Belt, Grant Thornton Bharat LLP (2024)
- Business Consulting and Innovation, Grant Thornton Bharat LLP (2024)
- Data Visualization and Dashboards with Excel and Cognos (2024)


#section("Achievements")

- 2nd place, Overall Best Summer Internship Project (SIP) competition, PGDM,
  IMI Bhubaneswar.
- Ranked 5th in the overall academic ranking of the PGDM programme, IMI
  Bhubaneswar.


#section("Extracurricular and Interests")

- *Senior Member, Branding and Admissions Committee, IMI Bhubaneswar:*
  produced 10+ reels (2,500+ views each on average) and grew Instagram
  engagement by 25%; organised a Rs 30,000 flash mob (60+ participants, 20%
  rise in applications) and a blood donation camp (170+ bags).
- *Senior Member, Vishleshan Club, IMI Bhubaneswar:* organised 5 industry
  sessions (PwC, Future Generali, Tata Sky) and published 5 issues of the
  DATAVERSE magazine.
- *Interests:* consumer technology, AI and sustainability; gym; learning the
  steel tongue drum.
