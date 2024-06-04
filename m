From: "Guillaume DELVIT" <guiguid@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix typo
Date: Tue, 04 Jun 2024 19:30:37 +0000
Message-ID: <317280.patch.85b88a02f691@nixpkgs.nixlore.dev>
In-Reply-To: <317280@nixpkgs.nixlore.dev>
References: <317280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317280/commits/85b88a02f6915b0be31e72925088443341ca78ac
X-GitHub-Login: guiguid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sqlpage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sqlpage/default.nix b/pkgs/servers/sqlpage/default.nix
index 590b74b30327..294b90e31bbb 100644
--- a/pkgs/servers/sqlpage/default.nix
+++ b/pkgs/servers/sqlpage/default.nix
@@ -74,9 +74,9 @@ rustPlatform.buildRustPackage rec {
       --replace-fail '/* !include https://cdn.jsdelivr.net/npm/tom-select@2.3.1/dist/js/tom-select.popular.min.js */' \
       "$(cat ${tomselect})"
     '';
-  
+
   cargoHash = "sha256-uDeQ6/hKJFD747sUeQbpQIIzbpcvQfsTbbx68m1GAKY=";
-  
+
   nativeBuildInputs = [
     pkg-config
   ];
