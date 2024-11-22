From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libutp_3_4: 0-unstable-2023-11-14 -> 0-unstable-2024-11-16
Date: Fri, 22 Nov 2024 19:52:10 +0000
Message-ID: <358244.patch.1d1234babf67@nixpkgs.nixlore.dev>
In-Reply-To: <358244@nixpkgs.nixlore.dev>
References: <358244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358244/commits/1d1234babf673c4af12854a53c0d734bb8306bcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/libutp/3.4.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/p2p/libutp/3.4.nix b/pkgs/applications/networking/p2p/libutp/3.4.nix
index 35a3b0a8f659..fb853354308c 100644
--- a/pkgs/applications/networking/p2p/libutp/3.4.nix
+++ b/pkgs/applications/networking/p2p/libutp/3.4.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "libutp";
-  version = "0-unstable-2023-11-14";
+  version = "0-unstable-2024-11-16";
 
   src = fetchFromGitHub {
     # Use transmission fork from post-3.4-transmission branch
     owner = "transmission";
     repo = pname;
-    rev = "52645d6d0fb16009e11d2f84469d2e43b7b6b48a";
-    hash = "sha256-pcPVkDEEtriN9zlEcVFKwKhhh51wpJGxYlcu7bH1RkI=";
+    rev = "490874c44a2ecf914404b0a20e043c9755fff47b";
+    hash = "sha256-ArUOr392s/rIplthSmHYXnqhO6i1PkkGV1jmQPQL7Yg=";
   };
 
   nativeBuildInputs = [ cmake ];
