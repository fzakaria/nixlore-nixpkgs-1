From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htgettoken: 2.0 -> 2.0-2
Date: Thu, 19 Sep 2024 13:14:03 +0000
Message-ID: <343024.patch.00be80a07ceb@nixpkgs.nixlore.dev>
In-Reply-To: <343024@nixpkgs.nixlore.dev>
References: <343024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343024/commits/00be80a07ceb5681a165b1578382f67bfd19a1eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htgettoken/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/htgettoken/package.nix b/pkgs/by-name/ht/htgettoken/package.nix
index 30d34adeb231..6fa7bc4baaac 100644
--- a/pkgs/by-name/ht/htgettoken/package.nix
+++ b/pkgs/by-name/ht/htgettoken/package.nix
@@ -7,13 +7,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "htgettoken";
-  version = "2.0";
+  version = "2.0-2";
 
   src = fetchFromGitHub {
     owner = "fermitools";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-yHUD8UaRNclALKKToFNzC49w5jivabXBt28xi6/u0Ow=";
+    hash = "sha256-1rF72zo/Jj4ZeEG2Nk6Wla+AfaDo5iPZhZP1j9WAK5I=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
