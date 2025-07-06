From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix: regenerate lockfile
Date: Sun, 06 Jul 2025 19:06:10 +0000
Message-ID: <423003.patch.96d3d9133baa@nixpkgs.nixlore.dev>
In-Reply-To: <423003@nixpkgs.nixlore.dev>
References: <423003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423003/commits/96d3d9133baae4e985cfa76dd722d0654d15c4d5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes some vulnerabilities in dependencies.
---
 .../tools/yarn2nix-moretea/yarn.nix           | 2158 +++++++++-----
 .../tools/yarn2nix-moretea/yarn2nix/yarn.lock | 2564 +++++++++++------
 2 files changed, 3044 insertions(+), 1678 deletions(-)

[nixlore: this patch is 396984 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn.nix b/pkgs/development/tools/yarn2nix-moretea/yarn.nix
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/96d3d9133baae4e985cfa76dd722d0654d15c4d5.patch
