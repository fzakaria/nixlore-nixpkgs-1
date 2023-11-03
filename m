From: =?utf-8?q?Alberto_Merino_Risue=C3=B1o?= <amerinor01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] station: 1.52.2 -> 2.5.0
Date: Fri, 03 Nov 2023 22:25:52 +0000
Message-ID: <265341.patch.b0f259639ced@nixpkgs.nixlore.dev>
In-Reply-To: <265341@nixpkgs.nixlore.dev>
References: <265341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265341/commits/b0f259639ced8c636ea9fbc6e18ddbba1756ac23
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/applications/networking/station/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/station/default.nix b/pkgs/applications/networking/station/default.nix
index fc42c2f0c50f..d051ee6ed7d4 100644
--- a/pkgs/applications/networking/station/default.nix
+++ b/pkgs/applications/networking/station/default.nix
@@ -6,7 +6,7 @@ let
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://github.com/getstation/desktop-app-releases/releases/download/v${version}/Station-x86_64.AppImage";
+    url = "https://github.com/getstation/desktop-app/releases/download/v${version}/Station-x86_64.AppImage";
     hash = "sha256-cv25EXFxIHhZb6raKBNdLq1srWN4BZYIXQ9cGzLuTBw=";
   };
 
