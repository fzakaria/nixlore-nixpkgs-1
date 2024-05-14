From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] linuxhw-edid-fetcher: unstable-2023-05-08 -> 0-unstable-2023-05-08
Date: Tue, 14 May 2024 23:58:24 +0000
Message-ID: <311795.patch.3f4f71f9a486@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795/commits/3f4f71f9a4868f34ffb862e31ac717faced9b75e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linuxhw-edid-fetcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix b/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
index 8eb9a4d5b7ad..18c91f1b18cd 100644
--- a/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
+++ b/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
@@ -20,7 +20,7 @@
 #     "${edids}/lib/firmware/edid/PG278Q_2014.bin";
 stdenv.mkDerivation rec {
   pname = "linuxhw-edid-fetcher";
-  version = "unstable-2023-05-08";
+  version = "0-unstable-2023-05-08";
 
   src = fetchFromGitHub {
     owner = "linuxhw";
