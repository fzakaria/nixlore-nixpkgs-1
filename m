From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: fix mainProgram on linux
Date: Wed, 22 Nov 2023 16:53:00 +0000
Message-ID: <269239.patch.f34f4bbf601a@nixpkgs.nixlore.dev>
In-Reply-To: <269239@nixpkgs.nixlore.dev>
References: <269239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269239/commits/f34f4bbf601a74c44b8dbe70d1e8da46d7e0da6a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/localsend/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
index 6590000f9e21..982bc5043bf0 100644
--- a/pkgs/applications/networking/localsend/default.nix
+++ b/pkgs/applications/networking/localsend/default.nix
@@ -54,7 +54,7 @@ let
     };
 
     meta = meta // {
-      mainProgram = "localsend_app";
+      mainProgram = "localsend";
     };
   };
 
