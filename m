From: "Ricardo Band" <email@ricardo.band>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add note about Epic Games permission to distribute the ISO
Date: Thu, 19 Dec 2024 01:10:31 +0000
Message-ID: <366387.patch.24b50ecbc52d@nixpkgs.nixlore.dev>
In-Reply-To: <366387@nixpkgs.nixlore.dev>
References: <366387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366387/commits/24b50ecbc52d41be591d00ab082a2914d4227bde
X-GitHub-Login: XenGi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/ut1999/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
index 5cbeefa674ed..3ca112a8cf4f 100644
--- a/pkgs/by-name/ut/ut1999/package.nix
+++ b/pkgs/by-name/ut/ut1999/package.nix
@@ -42,6 +42,8 @@ let
   unpackIso =
     runCommand "ut1999-iso"
       {
+        # This upload of the game is officially sanctioned by OldUnreal (who has received permission from Epic Games to link to archive.org) and the UT99.org community
+        # This is a copy of the original Unreal Tournament: Game of the Year Edition (also known as UT or UT99).
         src = fetchurl {
           url = "https://archive.org/download/ut-goty/UT_GOTY_CD1.iso";
           hash = "sha256-4YSYTKiPABxd3VIDXXbNZOJm4mx0l1Fhte1yNmx0cE8=";
