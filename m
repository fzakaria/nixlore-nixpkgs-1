From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?GitHub_Actions_eval_still_doesn=E2=80=99t_check_every_channel?= =?utf-8?q?=E2=80=90blocking_eval_issue?=
Date: Wed, 26 Mar 2025 17:12:26 +0000
Message-ID: <393430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393430
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cf. https://github.com/NixOS/nixpkgs/pull/392832#issuecomment-2755120361. We really need an eval action that will reliably tell when a PR will block the channel because of eval reasons. IIRC there were parts of `pkgs/top-level/nixpkgs-basic-release-checks.nix` that aren’t implemented still too.

~~ofborg built the tarball job in the past; @dasJ do you know why it stopped doing so?~~ Ah, it’s because it was only doing eval. But it seems like GHA doesn’t try to eval it at all.

cc @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393430
