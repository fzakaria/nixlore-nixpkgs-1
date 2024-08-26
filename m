From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qjournalctl: remove srgom
Date: Mon, 26 Aug 2024 00:36:30 +0000
Message-ID: <337369.patch.09db50016331@nixpkgs.nixlore.dev>
In-Reply-To: <337369@nixpkgs.nixlore.dev>
References: <337369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337369/commits/09db50016331aea11995e0f257f7258c27d3f363
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

srgom is inactive.
---
 pkgs/applications/system/qjournalctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/system/qjournalctl/default.nix b/pkgs/applications/system/qjournalctl/default.nix
index 5c8714677ad9..fc80c3f69df8 100644
--- a/pkgs/applications/system/qjournalctl/default.nix
+++ b/pkgs/applications/system/qjournalctl/default.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/pentix/qjournalctl";
     license = licenses.gpl3Only;
     platforms = platforms.all;
-    maintainers = with maintainers; [ srgom romildo ];
+    maintainers = with maintainers; [ romildo ];
   };
 }
