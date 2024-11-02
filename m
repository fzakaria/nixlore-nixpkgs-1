From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejabberd: typo acme -> mysql
Date: Sat, 02 Nov 2024 22:18:05 +0000
Message-ID: <353233.patch.6766fc6a2415@nixpkgs.nixlore.dev>
In-Reply-To: <353233@nixpkgs.nixlore.dev>
References: <353233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353233/commits/6766fc6a24157c262042993812e33a4018cbda4d
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index cee3ef9d13fc..f5be02e864cd 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -115,7 +115,7 @@ let
         buildInputs = [ sqlite ];
         buildPlugins = [ beamPackages.pc ];
       };
-      p1_mysql = prev.p1_acme.override { buildPlugins = [ beamPackages.pc ]; };
+      p1_mysql = prev.p1_mysql.override { buildPlugins = [ beamPackages.pc ]; };
       epam = prev.epam.override {
         buildInputs = [ pam ];
         buildPlugins = [ beamPackages.pc ];
