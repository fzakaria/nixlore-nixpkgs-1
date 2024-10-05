From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oath-toolkit: 2.6.11 -> 2.6.12
Date: Sat, 05 Oct 2024 06:39:48 +0000
Message-ID: <346617.patch.18e9a97ff835@nixpkgs.nixlore.dev>
In-Reply-To: <346617@nixpkgs.nixlore.dev>
References: <346617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346617/commits/18e9a97ff835d73ecf8d2e8ae3f4466b809750cd
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this fixes CVE-2024-47191 (privilege escalation), see
https://security.opensuse.org/2024/10/04/oath-toolkit-vulnerability.html
---
 pkgs/by-name/oa/oath-toolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oath-toolkit/package.nix b/pkgs/by-name/oa/oath-toolkit/package.nix
index aa4255860469..15fc4760bc37 100644
--- a/pkgs/by-name/oa/oath-toolkit/package.nix
+++ b/pkgs/by-name/oa/oath-toolkit/package.nix
@@ -8,11 +8,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "oath-toolkit";
-  version = "2.6.11";
+  version = "2.6.12";
 
   src = fetchurl {
     url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-/FEqSltG9MQ6sFhsMYn+zk1U9+ZJOX1voeI0KEMeLLQ=";
+    hash = "sha256-yv33ObHsSydkQcau2uZBFDS72HAHH2YVS5CcxuLZ6Lo=";
   };
 
   buildInputs = [ securityDependency ];
