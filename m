From: "Alister Hood" <alister.hood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] softmaker-office: 2024.1218 -> 2024.1220
Date: Sun, 18 Aug 2024 17:01:02 +0000
Message-ID: <335639.patch.b072e2cc2346@nixpkgs.nixlore.dev>
In-Reply-To: <335639@nixpkgs.nixlore.dev>
References: <335639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335639/commits/b072e2cc23468fc88d6ba7206e9722c7d3503eb8
X-GitHub-Login: AlisterH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/softmaker/softmaker_office.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/softmaker/softmaker_office.nix b/pkgs/applications/office/softmaker/softmaker_office.nix
index 5bdb339e9051..4dc430bdf636 100644
--- a/pkgs/applications/office/softmaker/softmaker_office.nix
+++ b/pkgs/applications/office/softmaker/softmaker_office.nix
@@ -6,9 +6,9 @@
   # Softmaker Office or when the upstream archive was replaced and
   # nixpkgs is not in sync yet.
 , officeVersion ? {
-  version = "1218";
+  version = "1220";
   edition = "2024";
-  hash = "sha256-Nqu2WpWuffMvpnvpeEtG31uBRbjatDmSzzJbxMwyP84=";
+  hash = "sha256-F1Srm3/4UPifYls21MhjbpxSyLaT0gEVzEMQF0gIzi0=";
 }
 
 , ... } @ args:
