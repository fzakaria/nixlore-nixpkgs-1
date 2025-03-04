From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yafc-ce: 2.8.0 -> 2.9.0
Date: Tue, 04 Mar 2025 10:47:53 +0000
Message-ID: <386985.patch.5e11455af4fe@nixpkgs.nixlore.dev>
In-Reply-To: <386985@nixpkgs.nixlore.dev>
References: <386985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386985/commits/5e11455af4fea63299a7875b98721dfc9bf8f800
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yafc-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
index 50397163d9b0..352f28dc7e7d 100644
--- a/pkgs/by-name/ya/yafc-ce/package.nix
+++ b/pkgs/by-name/ya/yafc-ce/package.nix
@@ -12,13 +12,13 @@ let
 in
 buildDotnetModule (finalAttrs: {
   pname = "yafc-ce";
-  version = "2.8.0";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "shpaass";
     repo = "yafc-ce";
     rev = finalAttrs.version;
-    hash = "sha256-d0LLwol68ywwFsUx7gC4S1MF+3HUTt7+F6rcL1j0Oj8=";
+    hash = "sha256-gEo2CXW4EDkPBD/PZZh2wzaoi2McMwGLd6HiTILX5sI=";
   };
 
   projectFile = [ "Yafc/Yafc.csproj" ];
