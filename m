From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] v4l-utils: change `${pname}` to string literal
Date: Sun, 22 Jun 2025 17:08:23 +0000
Message-ID: <419046.patch.e83b10463b93@nixpkgs.nixlore.dev>
In-Reply-To: <419046@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046/commits/e83b10463b93d6ee40b747e2240ed0c431bcd330
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...in fetchurl
cf. https://github.com/NixOS/nixpkgs/pull/336172
---
 pkgs/os-specific/linux/v4l-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
index d3fd157332a0..f8a544667ae2 100644
--- a/pkgs/os-specific/linux/v4l-utils/default.nix
+++ b/pkgs/os-specific/linux/v4l-utils/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   version = "1.24.1";
 
   src = fetchurl {
-    url = "https://linuxtv.org/downloads/${pname}/${pname}-${version}.tar.bz2";
+    url = "https://linuxtv.org/downloads/v4l-utils/v4l-utils-${version}.tar.bz2";
     hash = "sha256-y7f+imMH9c5TOgXN7XC7k8O6BjlaubbQB+tTt12AX1s=";
   };
 
