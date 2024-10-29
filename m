From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] corectrl: add Scrumplex as maintainer
Date: Tue, 29 Oct 2024 17:46:35 +0000
Message-ID: <352151.patch.3de92af786d2@nixpkgs.nixlore.dev>
In-Reply-To: <352151@nixpkgs.nixlore.dev>
References: <352151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352151/commits/3de92af786d2714c62cbfebb83462d6f554b0946
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/applications/misc/corectrl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/corectrl/default.nix b/pkgs/applications/misc/corectrl/default.nix
index fadb989bff4f..231360b71902 100644
--- a/pkgs/applications/misc/corectrl/default.nix
+++ b/pkgs/applications/misc/corectrl/default.nix
@@ -87,6 +87,7 @@ stdenv.mkDerivation rec{
     '';
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ Scrumplex ];
   };
 }
 # TODO: report upstream that libdrm is not detected at configure time
