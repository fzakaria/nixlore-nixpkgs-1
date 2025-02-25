From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: drop rust-analyzer-build-deps and update
Date: Tue, 25 Feb 2025 04:21:43 +0000
Message-ID: <384943.patch.d49d089022ea@nixpkgs.nixlore.dev>
In-Reply-To: <384943@nixpkgs.nixlore.dev>
References: <384943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384943/commits/d49d089022ea041dddf2f432b4f5dcf88985515f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #384934
---
 .../node-packages/node-packages.json          |    1 -
 .../node-packages/node-packages.nix           | 4628 ++++-------------
 pkgs/development/node-packages/overrides.nix  |    8 +-
 3 files changed, 1102 insertions(+), 3535 deletions(-)

[nixlore: this patch is 362718 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d49d089022ea041dddf2f432b4f5dcf88985515f.patch
