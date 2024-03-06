From: "jmarmstrong1207" <jm.armstrong1207@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dk: Fix hash
Date: Wed, 06 Mar 2024 08:27:17 +0000
Message-ID: <293702.patch.e68ed07011d5@nixpkgs.nixlore.dev>
In-Reply-To: <293702@nixpkgs.nixlore.dev>
References: <293702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293702/commits/e68ed07011d57116bc9d2a7523bafc24e817643e
X-GitHub-Login: jmarmstrong1207
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/dk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/dk/default.nix b/pkgs/applications/window-managers/dk/default.nix
index 52084836890e..09cddc31a748 100644
--- a/pkgs/applications/window-managers/dk/default.nix
+++ b/pkgs/applications/window-managers/dk/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "natemaia";
     repo = "dk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AzvpvcH0S8WJNzYXMwvF6CIRDXnh/c6B8g2iWDQI6Qw=";
+    hash = "sha256-wuEsfzy4L40tL/Lb5R1jMFa8UAvAqkI3iEd//D7lxGY=";
   };
 
   buildInputs = [
