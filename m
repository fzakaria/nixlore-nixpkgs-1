From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.asus-ec-sensors: 0.1.0-unstable-2022-07-10 -> 0.1.0-unstable-2025-01-10
Date: Tue, 11 Mar 2025 11:35:29 +0000
Message-ID: <388958.patch.3549f81196e9@nixpkgs.nixlore.dev>
In-Reply-To: <388958@nixpkgs.nixlore.dev>
References: <388958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388958/commits/3549f81196e91efbb624123a68c4d9b74c94a68d
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/asus-ec-sensors/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/asus-ec-sensors/default.nix b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
index 46b362bc47ef..681fd0556d8f 100644
--- a/pkgs/os-specific/linux/asus-ec-sensors/default.nix
+++ b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   name = "asus-ec-sensors-${version}-${kernel.version}";
-  version = "unstable-2022-07-10";
+  version = "0.1.0-unstable-2025-01-10";
 
   src = fetchFromGitHub {
     owner = "zeule";
     repo = "asus-ec-sensors";
-    rev = "5fbdd1461dc88fc952e02717b8120438ce5558b3";
-    sha256 = "sha256-kBGl8i7HzdItMoM7L91OfX6y+bqDfd22WICRg0n25pI=";
+    rev = "619d505b7055be618e9ba9d5e146fd641dbf3015";
+    sha256 = "sha256-vS8wNS53m495hmsI267R5Kq/j8Mo5491PJkUKRUpqPQ=";
   };
 
   hardeningDisable = [ "pic" ];
