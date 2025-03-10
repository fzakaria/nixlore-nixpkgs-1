From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libbass: update maintainer
Date: Mon, 10 Mar 2025 01:15:27 +0000
Message-ID: <388580.patch.0d3e1173fff2@nixpkgs.nixlore.dev>
In-Reply-To: <388580@nixpkgs.nixlore.dev>
References: <388580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388580/commits/0d3e1173fff2bcda445c3acb0d6ebc9cc60ce549
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/libbass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index e3774f939de1..1e9291a2fe58 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -103,7 +103,7 @@ let
         homepage = "https://www.un4seen.com/";
         license = licenses.unfreeRedistributable;
         platforms = builtins.attrNames bass.so;
-        maintainers = with maintainers; [ jacekpoz ];
+        maintainers = with maintainers; [ poz ];
       };
     };
 
