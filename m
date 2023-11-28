From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos-provided systemd hardening options are prone to cause problems for downstream users
Date: Tue, 28 Nov 2023 13:29:10 +0000
Message-ID: <270637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270637
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*EDIT: original title was `RFC: Should we turn all systemd hardening options to lib.mkOptionDefault?`*

Downstream issues where the configured nixos systemd service hardening options prevent certain niche use-cases are plentiful ([example](https://github.com/NixOS/nixpkgs/issues/258793)). These hardening options tend to skew towards making the services barely useable, thanks to `systemd-analyze`. Instead of [requiring end users to learn and use `lib.mkForce`](https://github.com/NixOS/nixpkgs/pull/267319#discussion_r1407499929), I believe we should ease adoption and wrap all systemd hardening options with `lib.mkOptionDefault`.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270637
