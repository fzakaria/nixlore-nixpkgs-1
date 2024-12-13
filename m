From: "Vincent Haupert" <vincent.haupert@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks-packages-updater: fix keyword argument name
Date: Fri, 13 Dec 2024 08:01:32 +0000
Message-ID: <364834.patch.424875d3f615@nixpkgs.nixlore.dev>
In-Reply-To: <364834@nixpkgs.nixlore.dev>
References: <364834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364834/commits/424875d3f6151fd29b0d8341c5fdab3936d09773
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luarocks-packages-updater/updater.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index 49ac8f8379df..e60fb0484fa1 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -123,7 +123,7 @@ class LuaEditor(pluginupdate.Editor):
     def get_update(
         self,
         input_file: str,
-        outfile: str,
+        output_file: str,
         config: FetchConfig,
         # TODO: implement support for adding/updating individual plugins
         to_update: list[str] | None,
@@ -142,7 +142,7 @@ class LuaEditor(pluginupdate.Editor):
             finally:
                 pass
 
-            self.generate_nix(results, outfile)
+            self.generate_nix(results, output_file)
 
             redirects = {}
             return redirects
