From: "sectracker-testing" <sectracker-testing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Moodle: lesson activity password bypass through php loose comparison
Date: Fri, 02 May 2025 10:50:39 +0000
Message-ID: <403595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403595
X-GitHub-Login: sectracker-testing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2024-45691](https://nvd.nist.gov/vuln/detail/CVE-2024-45691)
- [Nixpkgs security tracker issue](http://127.0.0.1:8000/issues/NIXPKGS-2025-0001)
- affected package maintainers: cc `@freezeboy`

## Description

A flaw was found in Moodle. When restricting access to a lesson activity with a password, certain passwords could be bypassed or less secure due to a loose comparison in the password-checking logic. This issue only affected passwords set to "magic hash" values.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version: 3.1
- Attack vector (AV): NETWORK
- Attack complexity (AC): LOW
- Privileges required (PR): LOW
- User interaction (UI): NONE
- Scope (S): UNCHANGED
- Confidentiality impact (C): LOW
- Integrity impact (I): LOW
- Availability impact (A): NONE

Affected packages
- `moodle` (4.4@nixos-24.05, 4.4.1@nixos-24.11, 4.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403595
