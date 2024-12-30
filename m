From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxHeaders: 6.12 -> 6.12.7
Date: Mon, 30 Dec 2024 11:08:37 +0000
Message-ID: <369357.patch.255bcd6fea77@nixpkgs.nixlore.dev>
In-Reply-To: <369357@nixpkgs.nixlore.dev>
References: <369357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369357/commits/255bcd6fea77f6b9c46e9413004189ffeb19da3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel-headers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 6f3b95dc6418..722965fed1e1 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -143,13 +143,13 @@ in
 
   linuxHeaders =
     let
-      version = "6.12";
+      version = "6.12.7";
     in
     makeLinuxHeaders {
       inherit version;
       src = fetchurl {
         url = "mirror://kernel/linux/kernel/v${lib.versions.major version}.x/linux-${version}.tar.xz";
-        hash = "sha256-saJWK+VuQq+z+EidTCp6xHKsIwmPHvHB5A2mAfVGJes=";
+        hash = "sha256-94X7ZIoOC2apQ7syKKS27WLJC5hc0ev2naXTjlidoM8=";
       };
       patches = [
         ./no-relocs.patch # for building x86 kernel headers on non-ELF platforms
