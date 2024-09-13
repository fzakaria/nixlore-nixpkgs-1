From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxptp: 4.3 -> 4.4
Date: Fri, 13 Sep 2024 05:03:52 +0000
Message-ID: <341483.patch.15461c9aef92@nixpkgs.nixlore.dev>
In-Reply-To: <341483@nixpkgs.nixlore.dev>
References: <341483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341483/commits/15461c9aef921a1b22acdbed230d243d593a7aed
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/linuxptp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/linuxptp/default.nix b/pkgs/os-specific/linux/linuxptp/default.nix
index 23f79e7f6653..66a03a4ffa32 100644
--- a/pkgs/os-specific/linux/linuxptp/default.nix
+++ b/pkgs/os-specific/linux/linuxptp/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "linuxptp";
-  version = "4.3";
+  version = "4.4";
 
   src = fetchFromGitHub {
     owner = "nwtime";
     repo = "linuxptp";
     rev = "v${version}";
-    hash = "sha256-FFBbbmVPP74p/OkqNXXgynBS/NcuPoYs3OCof11NZOI=";
+    hash = "sha256-w1buo+D8Mnd6ytMhQYhvCDqt+RejlNSN/iVjrDR+Khk=";
   };
 
   outputs = [ "out" "man" ];
