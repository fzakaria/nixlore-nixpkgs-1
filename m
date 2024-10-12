From: "webbureaucrat" <lu80mmgmt5nm@blurmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] @rescript/language-server: init at 1.58.0
Date: Sat, 12 Oct 2024 17:44:02 +0000
Message-ID: <348121.patch.6956de8dc2ce@nixpkgs.nixlore.dev>
In-Reply-To: <348121@nixpkgs.nixlore.dev>
References: <348121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348121/commits/6956de8dc2ceb169d4f0ac013bb8ee2c4efc1bf5
X-GitHub-Login: switch-to-gitlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the ReScript language server from npm.
---
 .../development/node-packages/composition.nix |    2 +-
 .../node-packages/main-programs.nix           |    1 +
 pkgs/development/node-packages/node-env.nix   |   10 +-
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 7473 ++++++++---------
 5 files changed, 3426 insertions(+), 4061 deletions(-)

[nixlore: this patch is 652875 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6956de8dc2ceb169d4f0ac013bb8ee2c4efc1bf5.patch
