From: "Wladislav Artsimovich" <60887273+FrostKiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update commit and hash of http_proxy_connect_module
Date: Mon, 28 Oct 2024 13:16:37 +0000
Message-ID: <351880.patch.1d875f56df41@nixpkgs.nixlore.dev>
In-Reply-To: <351880@nixpkgs.nixlore.dev>
References: <351880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351880/commits/1d875f56df410b7886e7400409270596f903f532
X-GitHub-Login: FrostKiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 6c6f80d5434c..8c13a7a95dab 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -42,9 +42,9 @@ let
       name = "http_proxy_connect_module_generic";
       owner = "chobits";
       repo = "ngx_http_proxy_connect_module";
-      # 2023-06-19
-      rev = "dcb9a2c614d376b820d774db510d4da12dfe1e5b";
-      hash = "sha256-AzMhTSzmk3osSYy2q28/hko1v2AOTnY/dP5IprqGlQo=";
+      # 2024-10-28
+      rev = "4f0b6c2297862148c59a0d585d6c46ccb7e58a39";
+      hash = "sha256-Yob2Z+a3ex3Ji6Zz8J0peOYnKpYn5PlC9KsQNcHCL9o=";
     };
 
     patches = [
