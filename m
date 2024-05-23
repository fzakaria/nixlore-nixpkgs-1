From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] CODEOWNERS: fix forgejo package path
Date: Thu, 23 May 2024 14:11:05 +0000
Message-ID: <313999.patch.cc8d3f8be34b@nixpkgs.nixlore.dev>
In-Reply-To: <313999@nixpkgs.nixlore.dev>
References: <313999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313999/commits/cc8d3f8be34b06c1e47cd6d6110a161712641457
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This slipped through the pkgs/by-name move in
3b4dad9b001a2c5cbc4282bb4b842903bbdeac2d.

(cherry picked from commit b8d9848dcbedf97f726aa26fd345aabefb9dc8b3)
---
 .github/CODEOWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 47d5d399f198..b91f753015eb 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -307,7 +307,7 @@ nixos/modules/services/networking/networkmanager.nix @Janik-Haag
 
 # Forgejo
 nixos/modules/services/misc/forgejo.nix      @bendlas @emilylange
-pkgs/applications/version-management/forgejo @bendlas @emilylange
+pkgs/by-name/fo/forgejo/package.nix          @bendlas @emilylange
 
 # Dotnet
 /pkgs/build-support/dotnet                  @IvarWithoutBones
