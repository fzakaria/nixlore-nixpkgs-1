From: "AwesomeQubic" <ThatQubicWah@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua: set mainProgram
Date: Wed, 30 Oct 2024 10:40:15 +0000
Message-ID: <352347.patch.5a0e96eddffe@nixpkgs.nixlore.dev>
In-Reply-To: <352347@nixpkgs.nixlore.dev>
References: <352347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352347/commits/5a0e96eddffe54c26f73baf3bf8f62e984693a42
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/interpreter.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index 0f7b65df95ef..082fa879e2f7 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -169,6 +169,7 @@ stdenv.mkDerivation (finalAttrs:
       management with incremental garbage collection, making it ideal
       for configuration, scripting, and rapid prototyping.
     '';
+    mainProgram = "lua";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
   };
