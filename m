From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Back to the old repo
Date: Thu, 27 Feb 2025 16:10:05 +0000
Message-ID: <385583.patch.4eb0e879359f@nixpkgs.nixlore.dev>
In-Reply-To: <385583@nixpkgs.nixlore.dev>
References: <385583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385583/commits/4eb0e879359fd6f3a07db88887a87ed4e24d0f13
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8125/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
index 0deb868b8c9b..b799eb3be19e 100644
--- a/pkgs/os-specific/linux/r8125/default.nix
+++ b/pkgs/os-specific/linux/r8125/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   pname = "r8125";
   version = "9.015.00";
   src = fetchFromGitHub {
-    owner = "alper-han";
+    owner = "louistakepillz";
     repo = "r8125";
     rev = version;
     sha256 = "sha256-ceJXSOyAFis2RVhjVhtoGai4/22Si4j1OG083A2jlt0=";
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   buildFlags = [ "modules" ];
 
   meta = with lib; {
-    homepage = "https://github.com/alper-han/r8125";
+    homepage = "https://github.com/louistakepillz/r8125";
     downloadPage = "https://www.realtek.com/Download/List?cate_id=584";
     description = "Realtek r8125 2.5G Ethernet driver";
     license = licenses.gpl2Plus;
