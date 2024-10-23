From: "m1dugh" <romain.le-miere@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] globalprotect-openconnect_2-gui: init at 2.3.9
Date: Wed, 23 Oct 2024 20:04:37 +0000
Message-ID: <350777.patch.7d3f352bb5b1@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777/commits/7d3f352bb5b1bf6ec94c6c583f755164f77d0e68
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4de9da69dcc9..d576769ffb74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19018,6 +19018,10 @@ with pkgs;
     SDL = SDL_sixel;
   };
 
+  globalprotect-openconnect_2-gui = globalprotect-openconnect_2.override {
+    withGui = true;
+  };
+
   yacreader = libsForQt5.callPackage ../applications/graphics/yacreader { };
 
   yamale = with python3Packages; toPythonApplication yamale;
