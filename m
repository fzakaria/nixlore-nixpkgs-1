From: "Andres Gongora" <mail@andresgongora.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove slic3r
Date: Thu, 07 Nov 2024 16:44:46 +0000
Message-ID: <354265.patch.a224f9267f98@nixpkgs.nixlore.dev>
In-Reply-To: <354265@nixpkgs.nixlore.dev>
References: <354265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354265/commits/a224f9267f98af7247be7eb9a2598914f1d3370d
X-GitHub-Login: andresgongora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Andres Gongora <mail@andresgongora.com>
---
 pkgs/applications/misc/bambu-studio/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index 3e62298e6ee4..168c3ccf72f9 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -28,7 +28,6 @@
   mesa,
   mpfr,
   nlopt,
-  slic3r,
   opencascade-occt_7_6,
   openvdb,
   opencv,
