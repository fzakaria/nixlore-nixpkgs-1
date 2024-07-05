From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] chore(chromium-bin): update sha256 for x86_64-darwin
Date: Fri, 05 Jul 2024 01:09:35 +0000
Message-ID: <324701.patch.290c4d7cb1c3@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/290c4d7cb1c38dc316dd2ccfc0b3c4f6768a5b63
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index a19ec07a79de..e0ee7e3d3699 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -13,7 +13,7 @@ let
     };
     x86_64-darwin = {
       arch = "Mac";
-      sha256 = "sha256-Dje78MSnczxHIzJG7xXkTUqF/nsdSOAvpKhGU/rxoTg=";
+      sha256 = "sha256-YVUPCu7+lpKksITsBncif2fqoo08iJ/+dCwnoftHpm8=";
       version = "1171203";
     };
   };
