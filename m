From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.@volar/vue-language-server: remove deprecated package
Date: Tue, 11 Jun 2024 20:50:53 +0000
Message-ID: <319134.patch.6443d95bda51@nixpkgs.nixlore.dev>
In-Reply-To: <319134@nixpkgs.nixlore.dev>
References: <319134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319134/commits/6443d95bda5103bd598f09fc84b9ffc7ae2636c0
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix    |     1 +
 pkgs/development/node-packages/node-env.nix   |    11 +-
 .../node-packages/node-packages.json          |     1 -
 .../node-packages/node-packages.nix           | 10439 +++++++---------
 pkgs/development/node-packages/overrides.nix  |     5 -
 5 files changed, 4418 insertions(+), 6039 deletions(-)

[nixlore: this patch is 822051 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6443d95bda5103bd598f09fc84b9ffc7ae2636c0.patch
