#import "@preview/touying:0.6.1": *
#import "@preview/touying-unistra-pristine:1.4.2": *
#import "@preview/zebraw:0.6.0": *

#show: zebraw

#show: unistra-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [CANFAR Science Platform],
    short-subtitle: [ADASS 2025],
    author: [Shiny Brar],
    date: [November 12, 2025],
    institution: [CADC],
    logo: image("assets/nrc.png", height: 80%),
  ),
  config-store(
    quotes: (
      left: "‘",
      right: "’",
    ),
    icon-links: (
      "image": (
        regex("\.(jpg|jpeg|png|bmp|svg|webp|tiff)$"),
        none,
      ),
    ),
  ),
)

#title-slide(
    logo: image("assets/nrc-canada.png", width: 100%),
    subtitle: "ADASS 2025",
)

// =====================================================================
// SECTION 1 — WHAT IS CANFAR?
#focus-slide(
  theme: "blue",
  [
    What is CANFAR Science Platform?
  ],
)

== What is CANFAR?

// NOTES 
// Hook + Core Idea: Move compute, not petabuyes

// Narrative: CANFAR is a cloud-native science platform beside CADC archives; browser-first,
// containers, persistent storage, collaborative groups.
// Live line: “Less time wiring infra; more time doing science.”

=== *Scalable • Cloud Native • Collaborative Workspace *

- Canadian Advanced Network for Astronomy Research, est. 2020

- #highlight(fill: blue.C)[One of the CADC's Mandate]: Provide Access to Data
#pause

- #highlight(fill: red.C)[Data Gravity] ⇒ Move Compute, not petabytes
- #highlight(fill: green.C)[One Place] for Analysis, Batch, Publication alongside CADC Data Archives.
- Currently: 3000+ Cores & 10TB+ RAM, A100 GPUs
- Soon™: 6000+ Cores & 20TB+ RAM, H100 GPUs
- https://www.canfar.net


// NOTES:
// Walk the diagram bottom-to-top:
// - Foundations: Identity Provider / Storage / Compute.
// - Access: Identity Access, POSIX + VOSpace, Kubernetes.
// - Core APIs: Group Membership, Cavern (storage), Skaha (sessions/jobs).
// - Surfaces: Group Mgmt UI, Science Portal, Python API, CLI, Container Registry.
// Emphasize: persistent storage separate from ephemeral compute; runs-as-user,
// VO standards friendliness (TAP/VOSpace).

#hero(
  image("assets/canfarArchitecture.svg", width: 110%),
  title: "Architecture",
  subtitle: "CANFAR Science Platform",
  hide-footer: false,
)

// =====================================================================
// SECTION 2 — WHO IS CANFAR FOR?
#focus-slide(
  theme: "ocean",
  [
    Who is CANFAR for?
  ],
)

= * Astronomers *

- * 7+ PB * of Archival Data with *5+ PB* annual egress

- Self-managed Groups with #highlight(fill: green.C)[Shared Projects Access & Storage]

#pause
- * Public or Private * & * Curated & User Contributed * Containers
- Notebooks, Desktop, Batch Processing, CARTA, CASA, Firefly, VSCode etc.
- * Runs as the user * so permissions are consistent across UI, CLI, Python.
#pause
- Request upto * 16 Cores & 192 GB RAM * per user session

== * Developers & Deployers *

=== * Open Source *

- Backend API + Clients + Helm Charts

- Everything is on Github
- Contributions are always welcomed :D

=== * Deployable *

- Currently deployed at 10+ sites worldwide as part of the SKA SRCnet Project

// =====================================================================
// SECTION 3 — WHAT’S NEW IN CANFAR?
#focus-slide(
  theme: "neon",
  [
    What’s new with CANFAR?
  ],
)

== *Formal Release Process*

After 4 years in beta, CANFAR Science Platform is now in a formal release process.

=== *Release Cadence*
- Every 3 months, starting with 2025.1 in September 2025
- New features introduced as feature flags in beta
- Atleast 6 months of bug fixes and deprecation warnings
- Installation & Migration Guides for Deployers

=== *Lockstep with SRCnet Program Iterations*

== *Improved User Experience*
#show image: it => {
  align(center, it)
}
#image("assets/docs.png", width: 110%)

=== * https://opencadc.org/canfar/latest *

// NOTES:
// Pitch scriptability: launch, inspect, logs, cleanup via Python or CLI.
== *Public Python Client & CLI*

#zebraw(
  numbering: false,
  ```bash
  pip install --user canfar
  ```
)

#zebraw(
  numbering: false,
  ```bash
  canfar create headless skaha/terminal:1.1.2 -- env
  ```
)

#[
  #show raw: set text(size: 14pt)

    ```python
    from canfar.sessions import Session

    with Session() as session:
        session.create(
            name="adasser",
            image="skaha/astroml:latest",
            kind="notebook",
        )
    ```
]

== *Improved User Experience*
#focus-slide(
  theme: "lavender",
  [
    Quick CLI Demo
  ],
)


== *Batch Scheduling with Kubernetes Kueue*

#image("assets/kueue.png", height: 82.5%)

#focus-slide(
  theme: "ocean",
  [
    What have we learned?
  ],
)

== What have we learned?

=== * Scale Really starts at >50 Nodes *

=== *Users and Use Cases are Unpredictable*

=== * Social Engineering *
  - Requested ≠ Needed
  - Utilization Challenges

#focus-slide(
  theme: "blue",
  [
    What's next for CANFAR?
  ],
)

=== *Metrics & Logs*
 - User & Admin Telemetry (LGTM Stack)
=== *Fair Share & Quotas*
=== *Official Container Library*
=== *UI Refresh*

#focus-slide(
  theme: "blue",
  [
    Danke!
  ],
)