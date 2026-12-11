From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librepo: librepo: null pointer dereference when parsing crafted repository metadata (dos)
Date: Fri, 11 Dec 2026 16:04:54 +0000
Message-ID: <600866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600866
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3956)

## [CVE-2026-149375](https://tracker.security.nixos.org/suggestions/by-id/91579) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149375))

**4.4 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Librepo: librepo: null pointer dereference when parsing crafted repository metadata (dos)**
A flaw was found in librepo, the library Red Hat Enterprise Linux package-management tools use to download and read repository information: crafted metadata served by a malicious or compromised repository endpoint can crash the client process during a routine, possibly unattended refresh. The impact is limited to denial of service (no code execution or data exposure is possible), and exploitation requires the attacker to already control the repository content the client receives.

### References

- https://github.com/rpm-software-management/librepo
- [RHBZ#2596124](https://bugzilla.redhat.com/show_bug.cgi?id=2596124) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-149375 (`x_refsource_REDHAT`, `vdb-entry`)

## Affected packages

- `librepo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librepo+in%3Atitle))
  - 1.20.0@master
  - 1.20.0@release-26.05
  - 1.20.0@release-26.11
- `python313Packages.librepo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.librepo+in%3Atitle))
  - 1.20.0@master
  - 1.20.0@release-26.05
  - 1.20.0@release-26.11
- `python314Packages.librepo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.librepo+in%3Atitle))
  - 1.20.0@master
  - 1.20.0@release-26.05
  - 1.20.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600866
