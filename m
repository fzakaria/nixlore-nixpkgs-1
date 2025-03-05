From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?The_build_failure_issue_template_doesn=E2=80=99t_have_a_good_op?= =?utf-8?q?tion_for_packages_without_a_Hydra_build_status?=
Date: Wed, 05 Mar 2025 14:05:36 +0000
Message-ID: <387305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387305
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The issue template for reporting build failures](https://github.com/NixOS/nixpkgs/blob/4f48368f11e7329735ab76d890f18f8d4be3f60f/.github/ISSUE_TEMPLATE/04_build_failure.yml) requires that you select a Hydra status for the build failure. These are the current options that the template gives you:

- Yes, Hydra can reproduce this build failure.
- No, Hydra cannot reproduce this build failure.
- Hydra is currently rebuilding this package.
- The last build job was manually cancelled.

For some build failures, none of those options are accurate. For example, [Hydra doesn’t attempt to build many packages on `i686-linux`](https://discourse.nixos.org/t/limited-cache-availability-for-i686-32-bits-x86-architecture/37626?u=jasonyundt). When a user reports an `i686-linux`-specific build failure, it’s not clear which of those options they should select. The “No, Hydra cannot reproduce this build failure.” option is probably the closest, but it would be more accurate to say that Hydra doesn’t try to build the package in the first place.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387305
