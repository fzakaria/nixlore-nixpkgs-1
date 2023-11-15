From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] jetty: 12.0.2 -> 12.0.3
Date: Wed, 15 Nov 2023 00:06:01 +0000
Message-ID: <267560.patch.4d77d2a63f18@nixpkgs.nixlore.dev>
In-Reply-To: <267560@nixpkgs.nixlore.dev>
References: <267560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267560/commits/4d77d2a63f18b622df8d15ba529761a3c92d62d5
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/jetty/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/jetty/default.nix b/pkgs/servers/http/jetty/default.nix
index 638f2b6e6a4b..d89001b4f76a 100644
--- a/pkgs/servers/http/jetty/default.nix
+++ b/pkgs/servers/http/jetty/default.nix
@@ -2,10 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jetty";
-  version = "12.0.2";
+  version = "12.0.3";
+
   src = fetchurl {
     url = "mirror://maven/org/eclipse/jetty/jetty-home/${version}/jetty-home-${version}.tar.gz";
-    hash = "sha256-DtlHTXjbr31RmK6ycDdiWOL7jIpbWNh0la90OnOhzvM=";
+    hash = "sha256-Z/jJKKzoqTPZnoFOMwbpSd/Kd1w+rXloKH+aw6aNrKs=";
   };
 
   dontBuild = true;
