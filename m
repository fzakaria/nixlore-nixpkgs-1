From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: 0-unstable-2025-02-21 -> 0-unstable-2025-04-18
Date: Thu, 24 Apr 2025 12:39:53 +0000
Message-ID: <401434.patch.0a0cc8a3f81a@nixpkgs.nixlore.dev>
In-Reply-To: <401434@nixpkgs.nixlore.dev>
References: <401434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401434/commits/0a0cc8a3f81a197d1b65fdb0d280321da22cfd0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index b241cbe1de63..3fdea35c48b1 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eliza";
-  version = "0-unstable-2025-02-21";
+  version = "0-unstable-2025-04-18";
   src = fetchFromGitHub {
     owner = "anthay";
     repo = "ELIZA";
-    rev = "27bcf6e5fb1d32812cc0aab8133fa5e395d41773";
-    hash = "sha256-/i8mckRQWTK1yI/MNaieSuE+dx94DMdrABkqf/bXQbM=";
+    rev = "1a185a37eb12078fa87e1034cc3eec88bfb90323";
+    hash = "sha256-YhtD7tF7yGcPj6a+L1/uh+bWu+L5qiQ2bpB6gZJie2I=";
   };
 
   doCheck = true;
