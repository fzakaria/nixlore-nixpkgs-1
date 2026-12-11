From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librelp: librelp: peer authentication bypass via improper tls peer validation
Date: Fri, 11 Dec 2026 16:06:22 +0000
Message-ID: <600881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600881
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3971)

## [CVE-2026-146709](https://tracker.security.nixos.org/suggestions/by-id/91916) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146709))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Librelp: librelp: peer authentication bypass via improper tls peer validation**
A flaw was found in librelp. An attacker on the network can bypass peer authentication to inject forged log entries or intercept sensitive log data. This issue occurs when Transport Layer Security (TLS) is configured with a list of permitted peers but no authentication mode is explicitly set, causing the system to accept unverified anonymous connections. An attacker can exploit this weakness to impersonate trusted log senders or receivers operating over the Reliable Event Logging Protocol (RELP).

### References

- [RHBZ#2595520](https://bugzilla.redhat.com/show_bug.cgi?id=2595520) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-146709 (`vdb-entry`, `x_refsource_REDHAT`)

## Affected packages

- `librelp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librelp+in%3Atitle))
  - 1.12.0@master
  - 1.12.0@release-26.05
  - 1.12.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600881
