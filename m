From: "Jun Matsushita" <jun@iilab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release.nix: add haskell.packages.ghc910.haskell-language-server to release
Date: Fri, 08 Nov 2024 16:50:04 +0000
Message-ID: <354537.patch.731e8265608f@nixpkgs.nixlore.dev>
In-Reply-To: <354537@nixpkgs.nixlore.dev>
References: <354537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354537/commits/731e8265608fe0f2bec8b22ae2c77b07b3407453
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index bf69d13c98f1..bb8707cca6b6 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -288,6 +288,7 @@ let
         "ghc94"
         "ghc96"
         "ghc98"
+        "ghc910"
       ] (compilerName: {
         inherit (packagePlatforms pkgs.haskell.packages.${compilerName})
           haskell-language-server;
