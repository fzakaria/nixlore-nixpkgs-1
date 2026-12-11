From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librelp: librelp: log interception and spoofing via improper tls certificate validation
Date: Fri, 11 Dec 2026 16:04:41 +0000
Message-ID: <600863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600863
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3953)

## [CVE-2026-146715](https://tracker.security.nixos.org/suggestions/by-id/91517) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146715))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Librelp: librelp: log interception and spoofing via improper tls certificate validation**
A flaw was found in librelp. When using the OpenSSL driver with Transport Layer Security (TLS) enabled and no Certificate Authority (CA) file configured, the library improperly accepts any certificate from the system's default trust store. A remote attacker could exploit this vulnerability through a man-in-the-middle attack to intercept sensitive log communications or inject spoofed log records.

### References

- [RHBZ#2592645](https://bugzilla.redhat.com/show_bug.cgi?id=2592645) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-146715 (`vdb-entry`, `x_refsource_REDHAT`)

## Affected packages

- `librelp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librelp+in%3Atitle))
  - 1.12.0@master
  - 1.12.0@release-26.05
  - 1.12.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600863
