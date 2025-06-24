From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rockstarlang: 2.0.30 -> 2.0.31
Date: Tue, 24 Jun 2025 19:10:31 +0000
Message-ID: <419655.patch.519949d2b23c@nixpkgs.nixlore.dev>
In-Reply-To: <419655@nixpkgs.nixlore.dev>
References: <419655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419655/commits/519949d2b23c8ed7b3ae26f9bb28829d7934b8cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rockstarlang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rockstarlang/package.nix b/pkgs/by-name/ro/rockstarlang/package.nix
index e7fbafe4a3a9..25cb0e0f0d20 100644
--- a/pkgs/by-name/ro/rockstarlang/package.nix
+++ b/pkgs/by-name/ro/rockstarlang/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "rockstarlang";
-  version = "2.0.30";
+  version = "2.0.31";
 
   src = fetchFromGitHub {
     owner = "RockstarLang";
     repo = "rockstar";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IqdObwJm+TiNnNkDg1cbvDI029RLn9i3hxP+wFW730g=";
+    hash = "sha256-243rN8hVaIfkEkkbgHZr2HKmqvG9KBVhvvoYJwoWgQs=";
   };
 
   projectFile = "Starship/Rockstar/Rockstar.csproj";
