From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dolibarr: security issues < 24.0.4
Date: Fri, 11 Dec 2026 12:47:40 +0000
Message-ID: <600781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600781
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3931)

## [CVE-2026-149672](https://tracker.security.nixos.org/suggestions/by-id/91465) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149672))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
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
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Dolibarr ERP CRM before 24.0.4 Missing Authorization via user/group/ldap.php**
Dolibarr ERP CRM before 24.0.4 contains a missing authorization vulnerability in htdocs/user/group/ldap.php that allows authenticated users without rights to access any user group by id. Attackers can view LDAP server hosts, ports, and group DN, and trigger action=dolibarr2ldap to create or overwrite group entries in the LDAP directory.

### References

- [dolibarr 24.0.4 Release Notes](https://github.com/Dolibarr/dolibarr/releases/tag/24.0.4) (`release-notes`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.3/htdocs/user/group/ldap.php#L53-L95 (`technical-description`)
- https://github.com/Dolibarr/dolibarr/commit/f6ad153b05b589865515cafa2843d21808290fd1 (`patch`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.3/htdocs/user/group/ldap.php#L138-L147 (`technical-description`)
- [VulnCheck Advisory: Dolibarr ERP CRM before 24.0.4 Missing Authorization via user/group/ldap.php](https://www.vulncheck.com/advisories/dolibarr-erp-crm-before-24.0.4-missing-authorization-via-user-group-ldap-php) (`third-party-advisory`)

## [CVE-2026-149670](https://tracker.security.nixos.org/suggestions/by-id/91948) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149670))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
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
- Modified Privileges Required (MPR): Low (L)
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

**Dolibarr before 24.0.4 Incorrect Authorization via objectdesc Filter in selectobject.php**
Dolibarr ERP CRM before 24.0.4 contains an incorrect authorization vulnerability in htdocs/core/ajax/selectobject.php that lets authenticated low-privileged users supply a Universal Search Filter via the objectdesc parameter. Attackers can list all users, expense reports and leave requests, and use the filter as a boolean oracle to recover other users' salary, birth date or private notes.

### References

- [dolibarr 24.0.4 Release Notes](https://github.com/Dolibarr/dolibarr/releases/tag/24.0.4) (`release-notes`)
- https://github.com/Dolibarr/dolibarr/commit/969a420e873d879d9fdf39e7bb5b17f5f58e6d05 (`patch`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.3/htdocs/core/ajax/selectobject.php#L98-L122 (`technical-description`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.3/htdocs/core/ajax/selectobject.php#L155-L174 (`technical-description`)
- [VulnCheck Advisory: Dolibarr before 24.0.4 Incorrect Authorization via objectdesc Filter in selectobject.php](https://www.vulncheck.com/advisories/dolibarr-before-24.0.4-incorrect-authorization-via-objectdesc-filter-in-selectobject-php) (`third-party-advisory`)

## [CVE-2026-149671](https://tracker.security.nixos.org/suggestions/by-id/91997) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149671))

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

**Dolibarr ERP CRM before 24.0.4 Missing Authorization via Donation payment.php**
Dolibarr ERP CRM before 24.0.4 contains a missing authorization vulnerability in htdocs/don/payment/payment.php that allows authenticated users without rights to view donation financial data. Attackers can request the page with action=create and sequential rowid values to read each donation's amount, paid sum, and remaining balance.

### References

- [dolibarr 24.0.4 Release Notes](https://github.com/Dolibarr/dolibarr/releases/tag/24.0.4) (`release-notes`)
- https://github.com/Dolibarr/dolibarr/commit/bdf9c9b71d0ef50a1dd57cc4b8469a219331f5c8 (`patch`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.3/htdocs/don/payment/payment.php#L53-L58 (`technical-description`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.3/htdocs/don/payment/payment.php#L169-L174 (`technical-description`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.3/htdocs/don/payment/payment.php#L270-L276 (`technical-description`)
- [VulnCheck Advisory: Dolibarr ERP CRM before 24.0.4 Missing Authorization via Donation payment.php](https://www.vulncheck.com/advisories/dolibarr-erp-crm-before-24.0.4-missing-authorization-via-donation-payment-php) (`third-party-advisory`)

### Additional comment
```
Needs a backport
```
## Affected packages

- `dolibarr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dolibarr+in%3Atitle))
  - 24.0.4@master
  - 23.0.4@release-26.05
  - 24.0.3@release-26.11

## Affected package maintainers

@GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600781
