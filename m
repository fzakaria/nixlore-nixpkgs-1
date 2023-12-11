From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/41] Shim-based ISO image for Secure Boot
Date: Mon, 11 Dec 2023 15:09:16 +0000
Message-ID: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:warning: This is a work in progress and I don't intend for this PR to be merged. I will instead be splitting individual changes from it when they make sense to integrate into nixpkgs as they are.

Pull requests representing portions of the work here:
- https://github.com/NixOS/nixpkgs/pull/255134
- https://github.com/NixOS/nixpkgs/pull/266474
- https://github.com/NixOS/nixpkgs/pull/267914
- https://github.com/NixOS/nixpkgs/pull/273535
- https://github.com/NixOS/nixpkgs/pull/273595
- https://github.com/NixOS/nixpkgs/pull/273642
- https://github.com/NixOS/nixpkgs/pull/276402
- _more to come..._

Other related stuff:
- https://github.com/systemd/systemd/issues/30943

Relevant repos (should be moved to NixOS org for finalisation):
- https://github.com/RaitoBezarius/nixos-shim ties this together with actually signing things
- https://github.com/lheckemann/shim-review will be our application to have our shim signed with a Microsoft-approved key

---
GitHub: https://github.com/NixOS/nixpkgs/pull/273567
base-commit: 57610d2f8f0937f39dbd72251e9614b1561942d8
