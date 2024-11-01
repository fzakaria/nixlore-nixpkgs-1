From: "Guillaume Desforges" <guillaume.desforges.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marp-cli: 3.4.0 to 4.0.0
Date: Fri, 01 Nov 2024 17:51:00 +0000
Message-ID: <352936.patch.da8f2b57afbf@nixpkgs.nixlore.dev>
In-Reply-To: <352936@nixpkgs.nixlore.dev>
References: <352936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352936/commits/da8f2b57afbf689e8b6cd20a8a346413cb3d585d
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade to marp-cli 4.0.0, also move to nodePackages
---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 9948 ++++++++---------
 pkgs/tools/typesetting/marp/default.nix       |   76 -
 pkgs/top-level/all-packages.nix               | 7058 ++++++++----
 4 files changed, 8974 insertions(+), 8109 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/marp/default.nix

[nixlore: this patch is 1291155 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/tools/typesetting/marp/default.nix b/pkgs/tools/typesetting/marp/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/da8f2b57afbf689e8b6cd20a8a346413cb3d585d.patch
