From: "Nikolay Petrov" <sungon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] another hash fix
Date: Fri, 22 Mar 2024 23:58:33 +0000
Message-ID: <298208.patch.5bc64f55ddfd@nixpkgs.nixlore.dev>
In-Reply-To: <298208@nixpkgs.nixlore.dev>
References: <298208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298208/commits/5bc64f55ddfdea423bef311dbc887f04f53a8800
X-GitHub-Login: ingon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zitadel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 2ceb88b2c920..14c9ff1a3ad8 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -22,7 +22,7 @@ let
     rev = "v${version}";
     hash = "sha256-Uv0iEIFkTdBAi0WDBQHf0ATs4L2FOU4NmiE9p1MHSa0=";
   };
-  goModulesHash = "sha256-PQch046YjYhAmVlNNdgDLWIqFvEpXRgXAYFMwSZmk4w=";
+  goModulesHash = "sha256-thd1bhbPVedYd+Yq1IYYUJFr66AWRTzA3DceCXFTEQo=";
 
   buildZitadelProtocGen = name:
     buildGoModule {
