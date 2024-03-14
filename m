From: "Auguste \"laggron42\" Charpentier" <laggron42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python-packages: reference aiohttp-json-rpc
Date: Thu, 14 Mar 2024 19:42:05 +0000
Message-ID: <295960.patch.e45f4cea7d69@nixpkgs.nixlore.dev>
In-Reply-To: <295960@nixpkgs.nixlore.dev>
References: <295960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295960/commits/e45f4cea7d6907dfefaaa938fe4793bc0a3b2436
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7066958e5e22..4d9ca88b58f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -267,6 +267,8 @@ self: super: with self; {
 
   aiohttp-jinja2 = callPackage ../development/python-modules/aiohttp-jinja2 { };
 
+  aiohttp-json-rpc = callPackage ../development/python-modules/aiohttp-json-rpc { };
+
   aiohttp-middlewares = callPackage ../development/python-modules/aiohttp-middlewares { };
 
   aiohttp-oauthlib = callPackage ../development/python-modules/aiohttp-oauthlib { };
