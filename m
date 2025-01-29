From: "Mia" <59005594+kawaiiepic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] change sha256 to hash
Date: Wed, 29 Jan 2025 18:37:34 +0000
Message-ID: <377790.patch.635db320d080@nixpkgs.nixlore.dev>
In-Reply-To: <377790@nixpkgs.nixlore.dev>
References: <377790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377790/commits/635db320d080fc5decff99abf0d1689e846a18f5
X-GitHub-Login: kawaiiepic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/ltc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
index 4148adcc6bab..51df5b17b99d 100644
--- a/pkgs/applications/misc/electrum/ltc.nix
+++ b/pkgs/applications/misc/electrum/ltc.nix
@@ -51,7 +51,7 @@ python3.pkgs.buildPythonApplication {
 
   src = fetchurl {
     url = "https://electrum-ltc.org/download/Electrum-LTC-${version}.tar.gz";
-    sha256 = "sha256-7F28cve+HD5JDK5igfkGD/NvTCfA33g+DmQJ5mwPM9Q=";
+    hash = "sha256-7F28cve+HD5JDK5igfkGD/NvTCfA33g+DmQJ5mwPM9Q=";
   };
 
   postUnpack = ''
