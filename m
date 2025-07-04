From: "tsandrini" <t@tsandrini.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mktxp: add pyyaml to dependencies
Date: Fri, 04 Jul 2025 23:14:30 +0000
Message-ID: <422550.patch.7ce26d97ab93@nixpkgs.nixlore.dev>
In-Reply-To: <422550@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550/commits/7ce26d97ab93f416f766142026242cf42972474a
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mktxp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index 9a6dd83f98a6..3c2c4855bb8e 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication {
     speedtest-cli
     waitress
     packaging
+    pyyaml
   ];
 
   meta = {
