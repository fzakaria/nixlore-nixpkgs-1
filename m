From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] clevis: adopted by AndersonTorres
Date: Fri, 08 Mar 2024 17:17:41 +0000
Message-ID: <294314.patch.10450ed8b2c9@nixpkgs.nixlore.dev>
In-Reply-To: <294314@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314/commits/10450ed8b2c9db545933ebec4b7d46dbed91b4c2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clevis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index fa1be45a5b99..c287948f6a50 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -85,6 +85,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/latchset/clevis";
     changelog = "https://github.com/latchset/clevis/releases/tag/v${version}";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ AndersonTorres ];
   };
 }
