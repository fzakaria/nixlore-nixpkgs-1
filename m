From: "hashelq" <105644136+hashelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update default.nix
Date: Fri, 16 Feb 2024 06:54:56 +0000
Message-ID: <289226.patch.ecf9e28b8ab0@nixpkgs.nixlore.dev>
In-Reply-To: <289226@nixpkgs.nixlore.dev>
References: <289226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289226/commits/ecf9e28b8ab06cfa4b5eaad7a8b03143cc2dcad2
X-GitHub-Login: hashelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/better-bencode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/better-bencode/default.nix b/pkgs/development/python-modules/better-bencode/default.nix
index 238f9b44efcd..44f425022df1 100644
--- a/pkgs/development/python-modules/better-bencode/default.nix
+++ b/pkgs/development/python-modules/better-bencode/default.nix
@@ -1,7 +1,7 @@
 { lib
-, python3Packages
 , fetchFromGitHub
-}: python3Packages.buildPythonPackage {
+, buildPythonPackage
+}: buildPythonPackage {
   pname = "better-bencode";
   version = "0.2.1";
 
