From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] luaPackages.busted: add meta.mainProgram
Date: Sun, 17 Nov 2024 15:27:20 +0000
Message-ID: <356736.patch.14bb9709a985@nixpkgs.nixlore.dev>
In-Reply-To: <356736@nixpkgs.nixlore.dev>
References: <356736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356736/commits/14bb9709a98590e4ae79315a57413480e0e6b2b2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index c202f92a2192..70323e1a9777 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -104,6 +104,7 @@ in
         --zsh completions/zsh/_busted \
         --bash completions/bash/busted.bash
     '';
+    meta.mainProgram = "busted";
   });
 
   cqueues = prev.cqueues.overrideAttrs (oa: rec {
