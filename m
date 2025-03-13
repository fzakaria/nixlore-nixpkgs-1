From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/slskd: remove useless inotify watches
Date: Thu, 13 Mar 2025 18:29:44 +0000
Message-ID: <389586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389586
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #389397

This is a temporary fix for an upstream bug that does a useless inotify watch of the whole nix store 😨

@melvyn2

I'd like to backport this PR, but I don't know how.

Cheers!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/389586
base-commit: 179281edd732072ef17b1743e26632d8d20426da
