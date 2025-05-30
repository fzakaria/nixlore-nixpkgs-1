From: "Hannes Graf" <misterhannes@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] seafile: update outdated https links
Date: Fri, 30 May 2025 13:26:07 +0000
Message-ID: <412345.patch.19644da459da@nixpkgs.nixlore.dev>
In-Reply-To: <412345@nixpkgs.nixlore.dev>
References: <412345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412345/commits/19644da459dab77e26f78bc63f7cb790af8bcaea
X-GitHub-Login: caldetas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/seafile.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
index b2d12234900a..37755700f1cf 100644
--- a/nixos/modules/services/networking/seafile.nix
+++ b/nixos/modules/services/networking/seafile.nix
@@ -59,7 +59,7 @@ in
       default = { };
       description = lib.mdDoc ''
         Configuration for ccnet, see
-        <https://manual.seafile.com/config/ccnet-conf/>
+        <https://manual.seafile.com/latest/config/ccnet-conf/>
         for supported values.
       '';
     };
@@ -91,7 +91,7 @@ in
       default = { };
       description = lib.mdDoc ''
         Configuration for seafile-server, see
-        <https://manual.seafile.com/config/seafile-conf/>
+        <https://manual.seafile.com/latest/config/seafile-conf/>
         for supported values.
       '';
     };
@@ -129,7 +129,7 @@ in
       type = types.lines;
       description = lib.mdDoc ''
         Extra config to append to `seahub_settings.py` file.
-        Refer to <https://manual.seafile.com/config/seahub_settings_py/>
+        Refer to <https://manual.seafile.com/latest/config/seahub_settings_py/>
         for all available options.
       '';
     };
