From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aliases: helpful error for 'autoReconfHook'
Date: Sat, 12 Jul 2025 02:01:18 +0000
Message-ID: <424488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424488
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People meant 'autoreconfHook'. We have a similar one for 'fetchFromGithub'.

I'm aware this isn't needed for arguments to package declarations (callPackage handles it), but I try to `nix-shell -p autoReconfHook` embarrassingly often.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424488
base-commit: aad4666edb2deea6443a0bb88bc0b2e087d5f3c5
