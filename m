From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vrcx: Add vrcx:// handler to desktop item
Date: Sun, 27 Apr 2025 00:37:22 +0000
Message-ID: <402174.patch.1f82d68766cd@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174/commits/1f82d68766cd1d11ef95439bf7847dd689100607
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index 508149e1d899..547c4b383476 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -94,6 +94,7 @@ buildNpmPackage {
         "Utility"
         "Application"
       ];
+      mimeTypes = [ "x-scheme-handler/vrcx" ];
     })
   ];
 
