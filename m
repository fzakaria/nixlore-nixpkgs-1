From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] unison: set meta.mainProgram
Date: Tue, 12 Dec 2023 01:49:11 +0000
Message-ID: <273691.patch.131dfbc6c3c5@nixpkgs.nixlore.dev>
In-Reply-To: <273691@nixpkgs.nixlore.dev>
References: <273691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273691/commits/131dfbc6c3c5a07bc92c0007e6cdeda73549bc89
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2320ecc51c69d5d83dcffa9fb60fd5ac2c8ef0b7)
---
 pkgs/applications/networking/sync/unison/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
index 10bc3ca68637..5245030fd7f3 100644
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ b/pkgs/applications/networking/sync/unison/default.nix
@@ -71,5 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ viric ];
     platforms = platforms.unix;
+    mainProgram = "unison";
   };
 })
