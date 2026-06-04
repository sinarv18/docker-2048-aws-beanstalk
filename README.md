\# Containerized 2048 Game Deployment on AWS Elastic Beanstalk



A hands-on DevOps and cloud infrastructure project demonstrating containerization, configuration optimization, and public cloud deployment. This project takes the classic 2048 web application, packages it using a hardened Docker configuration, and hosts it reliably on AWS infrastructure.



\---



\## 🛠️ Tech Stack \& Concepts

\* \*\*Containerization:\*\* Docker (Base OS: Ubuntu 22.04 LTS)

\* \*\*Web Server:\*\* Nginx (Configured for containerized foreground execution)

\* \*\*Cloud Platform:\*\* AWS (Elastic Beanstalk - Docker Platform)

\* \*\*Version Control:\*\* Git / GitHub CLI



\---



\## 🚀 Key Engineering Optimizations



\### 1. Hardened Base \& Clean Layer Caching

\* Leveraged an explicit `ubuntu:22.04` base image instead of unstable tags to ensure environment predictability.

\* Consolidated dependencies (`nginx`, `curl`, `zip`) inside a single `RUN` layer and included `rm -rf /var/lib/apt/lists/\*` to keep the final image footprint minimal.

\* Enforced `ENV DEBIAN\_FRONTEND=noninteractive` to prevent automated builds from hanging on regional prompts.



\### 2. Native Nginx Configuration Handling

\* Avoided destructive workflows that completely overwrite `nginx.conf`. Instead, the configuration safely instructs Nginx to run natively in the foreground directly via the `CMD` instruction (`-g "daemon off;"`), preventing premature container termination.



\### 3. Explicit Workspace Scoping

\* Utilized Docker's native `WORKDIR` directive to establish predictable execution contexts for asset extraction rather than relying on brittle shell-level directory chaining (`cd`).



\---



\## 🏃 How to Run Locally



\### Prerequisites

\* Docker Desktop installed and running.

\* Git Bash or a terminal environment.



\### Execution Steps

1\. \*\*Clone the repository:\*\*

```bash

&#x20;  git clone \[https://github.com/YOUR-GITHUB-USERNAME/docker-2048-aws-beanstalk.git](https://github.com/YOUR-GITHUB-USERNAME/docker-2048-aws-beanstalk.git)

&#x20;  cd docker-2048-aws-beanstalk

