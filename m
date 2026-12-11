From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n: security issues < 2.49.7
Date: Fri, 11 Dec 2026 13:59:58 +0000
Message-ID: <600824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600824
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3952)

## [CVE-2026-149414](https://tracker.security.nixos.org/suggestions/by-id/91497) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149414))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**n8n before 2.49.2 Expression Sandbox Escape RCE via V8 Isolate**
n8n before 2.49.2 and 3.x before 3.4.0 contains a sandbox escape vulnerability in workflow expression evaluation, where a flaw in how the bundled V8 engine internalizes certain strings lets a crafted expression corrupt memory and escape the V8 isolate. Authenticated users who can create and run workflows can exploit this to execute arbitrary code in the main n8n process with the privileges of the n8n service user.

### References

- [GitHub Security Advisory (GHSA-w6f8-8qh4-h3j4)](https://github.com/n8n-io/n8n/security/advisories/GHSA-w6f8-8qh4-h3j4) (`vendor-advisory`)
- [VulnCheck Advisory: n8n before 2.49.2 Expression Sandbox Escape RCE via V8 Isolate](https://www.vulncheck.com/advisories/n8n-before-2.49.2-expression-sandbox-escape-rce-via-v8-isolate) (`third-party-advisory`)

## [CVE-2026-149415](https://tracker.security.nixos.org/suggestions/by-id/91965) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149415))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:N/SC:L/SI:L/SA:L
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
- Modified Subsequent System Impact Availability (MSA): Low (L)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**n8n before 2.49.0 Improper Authorization via Chroma Vector Store Node**
n8n before 2.49.0 and 3.x before 3.3.0 contains an improper authorization vulnerability in the Chroma Vector Store node, which accepts a Chroma Cloud credential with an empty API key and then falls back to the n8n process's CHROMA_API_KEY environment variable. A member who can create credentials and run workflows can save such a credential to read, overwrite, or delete collections in the host's Chroma Cloud account.

### References

- [GitHub Security Advisory (GHSA-g45f-rmpv-24vc)](https://github.com/n8n-io/n8n/security/advisories/GHSA-g45f-rmpv-24vc) (`vendor-advisory`)
- [VulnCheck Advisory: n8n before 2.49.0 Improper Authorization via Chroma Vector Store Node](https://www.vulncheck.com/advisories/n8n-before-2.49.0-improper-authorization-via-chroma-vector-store-node) (`third-party-advisory`)

## [CVE-2026-149417](https://tracker.security.nixos.org/suggestions/by-id/92028) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149417))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**n8n before 1.123.102, 2.49.7, 2.50.2 and 3.4.1 Denial of Service via WebSocket Upgrades**
n8n before 1.123.102, 2.49.7, 2.50.2 and 3.4.1 contains a resource exhaustion vulnerability that allows unauthenticated attackers to exhaust file descriptors via unhandled WebSocket upgrade requests. Attackers can repeatedly send upgrade requests on unclaimed paths that are never closed, making the editor, API and production webhooks unresponsive until restart.

### References

- [GitHub Security Advisory (GHSA-p3cc-p7wp-f2x7)](https://github.com/n8n-io/n8n/security/advisories/GHSA-p3cc-p7wp-f2x7) (`vendor-advisory`)
- [VulnCheck Advisory: n8n before 1.123.102, 2.49.7, 2.50.2 and 3.4.1 Denial of Service via WebSocket Upgrades](https://www.vulncheck.com/advisories/n8n-before-1.123.102-2.49.7-2.50.2-and-3.4.1-denial-of-service-via-websocket-upgrades) (`third-party-advisory`)

## [CVE-2026-149416](https://tracker.security.nixos.org/suggestions/by-id/92150) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149416))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**n8n before 2.50.2 Information Disclosure via Unredacted Node Errors**
n8n before 2.49.7, 2.50.x before 2.50.2, and 3.x before 3.4.1 includes the full, unredacted error object in node status messages sent to the editor when execution data redaction is enabled. A project editor who can run workflows but cannot reveal redacted data can read error details, such as request URLs, response bodies, or credential values, for executions they start.

### References

- [GitHub Security Advisory (GHSA-rqx8-m8xf-23ff)](https://github.com/n8n-io/n8n/security/advisories/GHSA-rqx8-m8xf-23ff) (`vendor-advisory`)
- [VulnCheck Advisory: n8n before 2.50.2 Information Disclosure via Unredacted Node Errors](https://www.vulncheck.com/advisories/n8n-before-2.50.2-information-disclosure-via-unredacted-node-errors) (`third-party-advisory`)

## Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle))
  - 2.39.6@master
  - 2.39.6@release-26.05
  - 2.39.6@release-26.11

## Affected package maintainers

@wrbbz, @gepbird, @sweenu, @AdrienLemaire

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600824
