From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvrh: 0.1.9 -> 0.1.12
Date: Sat, 12 Oct 2024 19:55:32 +0000
Message-ID: <348141.patch.9234905dee8b@nixpkgs.nixlore.dev>
In-Reply-To: <348141@nixpkgs.nixlore.dev>
References: <348141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348141/commits/9234905dee8bfa23c64519ff5cbfff49ffc60e93
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mikew/nvrh/compare/refs/tags/v0.1.9...v0.1.12

Changelog: https://github.com/mikew/nvrh/blob/refs/tags/v0.1.12/CHANGELOG.md
---
 pkgs/by-name/nv/nvrh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvrh/package.nix b/pkgs/by-name/nv/nvrh/package.nix
index 63d452229409..e07c9649706f 100644
--- a/pkgs/by-name/nv/nvrh/package.nix
+++ b/pkgs/by-name/nv/nvrh/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "nvrh";
-  version = "0.1.9";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "mikew";
     repo = "nvrh";
     rev = "refs/tags/v${version}";
-    hash = "sha256-QM8VVvNTPvu6Yg1G8FW/694RyTbw36AqkvISeP70gpE=";
+    hash = "sha256-rOEzzKvz4z0KEu39snNJsxr9chx/hCf5PCQ99NJR4qI=";
   };
 
   postPatch = ''
