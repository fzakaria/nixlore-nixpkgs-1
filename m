From: "Gaurang Ingale" <gaurang.ingale@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Test permissions
Date: Mon, 29 Jan 2024 21:35:04 +0000
Message-ID: <284843.patch.7d2f04a434ea@nixpkgs.nixlore.dev>
In-Reply-To: <284843@nixpkgs.nixlore.dev>
References: <284843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284843/commits/7d2f04a434ea78e8b154f036a208f5f054dfffbc
X-GitHub-Login: gaurang-ingale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/microsoft-edge/browser.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
index a23d6ab2d8cb..73f5380b0a8f 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
@@ -99,6 +99,7 @@ stdenv.mkDerivation rec {
       ];
     };
   in ''
+    ls -al opt/microsoft/msedge/msedge-sandbox
     chmod 4755 opt/microsoft/msedge/msedge-sandbox
 
     patchelf \
