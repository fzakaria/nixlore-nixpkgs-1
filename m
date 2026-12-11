From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grav_2: security issues < 2.2.35
Date: Fri, 11 Dec 2026 13:24:48 +0000
Message-ID: <600799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600799
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3938)

## [CVE-2026-149470](https://tracker.security.nixos.org/suggestions/by-id/91602) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149470))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Grav 2.0.0 before 2.2.35 Arbitrary File Read via Asset Pipeline**
Grav from 2.0.0 before 2.2.35 contains an arbitrary file read vulnerability in the asset pipeline that allows publishers to copy server files into public bundles by abusing unchecked local asset reads. Attackers can set a crafted recaptcha_site_key with a fragment and ../ segments, then send an HTTPS request with a spoofed Host header to leak api-private.php and forge super-admin API tokens.

### References

- [GitHub Security Advisory (GHSA-68qm-j78c-xpxx)](https://github.com/getgrav/grav/security/advisories/GHSA-68qm-j78c-xpxx) (`vendor-advisory`)
- [VulnCheck Advisory: Grav 2.0.0 before 2.2.35 Arbitrary File Read via Asset Pipeline](https://www.vulncheck.com/advisories/grav-2.0.0-before-2.2.35-arbitrary-file-read-via-asset-pipeline) (`third-party-advisory`)

## [CVE-2026-149464](https://tracker.security.nixos.org/suggestions/by-id/91649) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149464))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Grav before 2.2.35 Account Takeover via Flex user-accounts Create Task**
Grav from 2.0.0 before 2.2.35 and the Grav Flex Objects plugin before 1.4.20 contain an authorization bypass in front-end Flex user-accounts forms: the create task does not reject existing objects, and FlexObject::check() skips its permission test when no user is passed. An attacker holding only admin.users.create can post task=create to an existing account's id: route with a chosen email and password, then sign in as that non-super account and inherit its permissions.

### References

- [GitHub Security Advisory (GHSA-c76m-5vv2-6cmh)](https://github.com/getgrav/grav/security/advisories/GHSA-c76m-5vv2-6cmh) (`vendor-advisory`)
- [VulnCheck Advisory: Grav before 2.2.35 Account Takeover via Flex user-accounts Create Task](https://www.vulncheck.com/advisories/grav-before-2.2.35-account-takeover-via-flex-user-accounts-create-task) (`third-party-advisory`)

## [CVE-2026-149469](https://tracker.security.nixos.org/suggestions/by-id/91718) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149469))

**8.5 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:A/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Active (A)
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

**Grav 2.0.0 before 2.2.35 Session Hijacking via Form Upload Flash Folder**
Grav 2.0.0 before 2.2.35 names the temporary folder for pending form uploads after the visitor's raw PHP session id, and the Form plugin writes that path into saved form entries. A publisher with page edit rights can create a form with a file field and save action, wait for a signed-in super admin to upload a file through it, read the saved entry over HTTP, and replay the session cookie to take over the site.

### References

- [GitHub Security Advisory (GHSA-535p-q4f5-hc5c)](https://github.com/getgrav/grav/security/advisories/GHSA-535p-q4f5-hc5c) (`vendor-advisory`)
- [VulnCheck Advisory: Grav 2.0.0 before 2.2.35 Session Hijacking via Form Upload Flash Folder](https://www.vulncheck.com/advisories/grav-2.0.0-before-2.2.35-session-hijacking-via-form-upload-flash-folder) (`third-party-advisory`)

## [CVE-2026-149465](https://tracker.security.nixos.org/suggestions/by-id/92039) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149465))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Grav 2.0.0 before 2.2.35 Plain-Text Password Disclosure via Flex User API**
Grav from 2.0.0 before 2.2.35 and the Grav API plugin before 1.1.26 contain an information disclosure vulnerability that allows users with api.access and admin.users.read to read plain-text passwords because the password field is omitted from SECRET_FIELDS. Attackers can request /api/v1/flex-objects/user-accounts/<name> for accounts with unhashed password lines, then authenticate as them, including super admins.

### References

- [GitHub Security Advisory (GHSA-fhgv-f82r-jm2p)](https://github.com/getgrav/grav/security/advisories/GHSA-fhgv-f82r-jm2p) (`vendor-advisory`)
- [VulnCheck Advisory: Grav 2.0.0 before 2.2.35 Plain-Text Password Disclosure via Flex User API](https://www.vulncheck.com/advisories/grav-2.0.0-before-2.2.35-plain-text-password-disclosure-via-flex-user-api) (`third-party-advisory`)

### Additional comment
```
Needs a backport on 26.11
```
## [CVE-2026-149468](https://tracker.security.nixos.org/suggestions/by-id/92102) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149468))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**Grav before 2.2.35 Stored XSS via .var Type-Map File Upload**
Grav before 1.7.53.12 and 2.0.0 before 2.2.35, and the Grav API plugin before 1.1.26, contain a stored cross-site scripting vulnerability because Utils::checkFilename() does not refuse the var extension. As a result, uploads named like photo.var.jpg are served by Debian and Ubuntu Apache's type-map handler as attacker-controlled HTML. Anonymous visitors (via public Form plugin file fields) or publishers and api.media.write holders (via the API plugin) can upload such files, and the script runs when a super admin opens the file's URL, letting the attacker create a new super-admin account.

### References

- [GitHub Security Advisory (GHSA-f4c2-g57p-vcx9)](https://github.com/getgrav/grav/security/advisories/GHSA-f4c2-g57p-vcx9) (`vendor-advisory`)
- [VulnCheck Advisory: Grav before 2.2.35 Stored XSS via .var Type-Map File Upload](https://www.vulncheck.com/advisories/grav-before-2.2.35-stored-xss-via-var-type-map-file-upload) (`third-party-advisory`)

## [CVE-2026-149466](https://tracker.security.nixos.org/suggestions/by-id/91298) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149466))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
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

**Grav 2.0.0 before 2.2.35 Page Permission Bypass via Flex Pages Forms**
Grav from 2.0.0 before 2.2.35 contains an authorization bypass vulnerability that allows page editors to overwrite or strip permissions from pages through front-end Flex pages forms. Attackers can resubmit stale form flash storage keys to overwrite protected pages, or post an empty template to rename default.md and remove inherited permission rules.

### References

- [GitHub Security Advisory (GHSA-q3hm-3pg3-x54r)](https://github.com/getgrav/grav/security/advisories/GHSA-q3hm-3pg3-x54r) (`vendor-advisory`)
- [VulnCheck Advisory: Grav 2.0.0 before 2.2.35 Page Permission Bypass via Flex Pages Forms](https://www.vulncheck.com/advisories/grav-2.0.0-before-2.2.35-page-permission-bypass-via-flex-pages-forms) (`third-party-advisory`)

## [CVE-2026-149467](https://tracker.security.nixos.org/suggestions/by-id/91883) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149467))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): High (H)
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
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Grav 2.0.0 before 2.2.35 Path Traversal via Page Language Frontmatter**
Grav 2.x before 2.2.35, with the API plugin before 1.1.26, contains a path traversal vulnerability because an unvalidated page language from frontmatter is used to build the file name when a page's template changes. Authenticated publishers can PATCH their own page with a language such as x/../../policy/default to overwrite permission-protected pages and other .md files, stripping the permissions their child pages inherit.

### References

- [GitHub Security Advisory (GHSA-f839-hcfg-jjpw)](https://github.com/getgrav/grav/security/advisories/GHSA-f839-hcfg-jjpw) (`vendor-advisory`)
- [VulnCheck Advisory: Grav 2.0.0 before 2.2.35 Path Traversal via Page Language Frontmatter](https://www.vulncheck.com/advisories/grav-2.0.0-before-2.2.35-path-traversal-via-page-language-frontmatter) (`third-party-advisory`)

## [CVE-2026-149471](https://tracker.security.nixos.org/suggestions/by-id/91580) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149471))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Grav 2.0.0 before 2.2.35 Twig Sandbox Bypass via Page metadata() and taxonomy()**
Grav 2.0.0 before 2.2.35 contains a Twig sandbox bypass vulnerability that allows publishers to read restricted configuration by passing objects to allowlisted page metadata() and taxonomy() accessors. Attackers can print secrets such as SMTP passwords on public pages and steal a visiting super admin's session cookie to gain API control.

### References

- [GitHub Security Advisory (GHSA-62mf-c42h-rr8h)](https://github.com/getgrav/grav/security/advisories/GHSA-62mf-c42h-rr8h) (`vendor-advisory`)
- [VulnCheck Advisory: Grav 2.0.0 before 2.2.35 Twig Sandbox Bypass via Page metadata() and taxonomy()](https://www.vulncheck.com/advisories/grav-2.0.0-before-2.2.35-twig-sandbox-bypass-via-page-metadata-and-taxonomy) (`third-party-advisory`)

## Affected packages

- `grav_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+grav_2+in%3Atitle))
  - 2.2.35@master
  - 2.2.29@release-26.11
- `grav` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+grav+in%3Atitle))
  - 1.7.53.5@master
  - 1.7.53.5@release-26.05
  - 1.7.53.5@release-26.11

## Affected package maintainers

@rycee

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600799
