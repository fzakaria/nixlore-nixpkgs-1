From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] review's fixes
Date: Wed, 12 Feb 2025 13:47:59 +0000
Message-ID: <381460.patch.f07efc718004@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/f07efc718004ae1291180038c4d0a0fba0f86fe5
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posting/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index de737d0c0589..e4a7c22fba79 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -22,7 +22,6 @@
   pydantic-settings,
   python-dotenv,
   watchfiles,
-  rich,
   toml,
   typer,
 }: let
