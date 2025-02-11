From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slskd: 0.22.1 -> 0.22.2
Date: Tue, 11 Feb 2025 18:38:23 +0000
Message-ID: <381245.patch.866e7f45225c@nixpkgs.nixlore.dev>
In-Reply-To: <381245@nixpkgs.nixlore.dev>
References: <381245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381245/commits/866e7f45225c12e7a61063d317b20e200c63974a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slskd/slskd/compare/0.22.1...0.22.2

Changelog: https://github.com/slskd/slskd/releases/tag/0.22.2
(cherry picked from commit fe1e0f9f0fdeaa7d51f01119a9dadbf819ce860e)
---
 pkgs/by-name/sl/slskd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index 2941a701cbe4..1192c5536dd0 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -19,13 +19,13 @@ let
 in
 buildDotnetModule rec {
   pname = "slskd";
-  version = "0.22.1";
+  version = "0.22.2";
 
   src = fetchFromGitHub {
     owner = "slskd";
     repo = "slskd";
     tag = version;
-    hash = "sha256-2IMEkNc7LqevTwsW6r6WR+2xH760wFYT5/S8dvjOz4o=";
+    hash = "sha256-Arf/QOq0wYely+CYwb4sJXsxB2BbEHZ2bUNyqeGbFdg=";
   };
 
   nativeBuildInputs = [
