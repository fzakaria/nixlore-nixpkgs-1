From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] belle-sip: 5.2.98 -> 5.2.112
Date: Tue, 17 Oct 2023 09:32:58 +0000
Message-ID: <261597.patch.0c644f50adcc@nixpkgs.nixlore.dev>
In-Reply-To: <261597@nixpkgs.nixlore.dev>
References: <261597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261597/commits/0c644f50adcc3c8f7da3039928bf5acf3e81994a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/belle-sip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/belle-sip/default.nix b/pkgs/development/libraries/belle-sip/default.nix
index 338b0082be5e..bc8faf7e1021 100644
--- a/pkgs/development/libraries/belle-sip/default.nix
+++ b/pkgs/development/libraries/belle-sip/default.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "belle-sip";
-  version = "5.2.98";
+  version = "5.2.112";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     group = "BC";
     repo = pname;
     rev = version;
-    hash = "sha256-PZnAB+LOlwkiJO0ICqYqn0TgqQY2KdUbgGJRFSzGxdE=";
+    hash = "sha256-HMeR/0QWAYgaa5emKz+eXfeFS0scY0ZexcNbIOJouFs=";
   };
 
   nativeBuildInputs = [ cmake ];
