From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: add lua team for lua-modules
Date: Mon, 07 Apr 2025 14:47:21 +0000
Message-ID: <396837.patch.0d6ce2cb8b4d@nixpkgs.nixlore.dev>
In-Reply-To: <396837@nixpkgs.nixlore.dev>
References: <396837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396837/commits/0d6ce2cb8b4d442f440cdac50ed42ec1e9c25bae
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatically notify lua team on lua module updates.
---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 97a2a4220afb..74309937538a 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -329,6 +329,9 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 # Kakoune
 /pkgs/applications/editors/kakoune     @philiptaron
 
+# LuaPackages
+/pkgs/development/lua-modules         @NixOS/lua
+
 # Neovim
 /pkgs/applications/editors/neovim      @NixOS/neovim
 
