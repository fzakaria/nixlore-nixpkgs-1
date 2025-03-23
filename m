From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "cargo-about: 0.6.6 -> 0.7.1"
Date: Sun, 23 Mar 2025 09:45:25 +0000
Message-ID: <392316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392316
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#392011

I messed up, as this broke `zed-editor`. I am not in a position right now to fix `zed-editor`, so I propose to revert this patch to unbreak it.

If someone else wants to chime in and fix the `zed-editor` (which would be the preferred way of course), that'd be awesome!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392316
base-commit: e2da8eb717495480f2e74f28f3d2770f8b9949bb
