From: "Elmo Todurov" <elmo_git@todurov.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tome2: update version, fixes compilation
Date: Thu, 29 Aug 2024 14:04:28 +0000
Message-ID: <338189.patch.d65a53e40cfc@nixpkgs.nixlore.dev>
In-Reply-To: <338189@nixpkgs.nixlore.dev>
References: <338189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338189/commits/d65a53e40cfca98205a76cbeea84d29505cb9d46
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tome2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tome2/package.nix b/pkgs/by-name/to/tome2/package.nix
index 7d054543c26b..5542012bd665 100644
--- a/pkgs/by-name/to/tome2/package.nix
+++ b/pkgs/by-name/to/tome2/package.nix
@@ -35,8 +35,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "tome2";
     repo = "tome2";
-    rev = "4e6a906c80ff07b75a6acf4ff585b47303805e46";
-    sha256 = "06bddj55y673d7bnzblk8n01z32l6k2rad3bpzr8dmw464hx4wwf";
+    rev = "2209ab83f31967b6ca0b1ba6ef298bde5a82fbd4";
+    hash = "sha256-bZx+v7soiRqsfpeNZBJmtyVXBSIjujRZ+SypEuctIG8=";
   };
 
   buildInputs = [
