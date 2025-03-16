From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luajit: add mainProgram
Date: Sun, 16 Mar 2025 18:21:49 +0000
Message-ID: <390449.patch.3ae41e4dd84f@nixpkgs.nixlore.dev>
In-Reply-To: <390449@nixpkgs.nixlore.dev>
References: <390449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390449/commits/3ae41e4dd84fcb48067a3e6ccc296d2bbdf2a278
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 88d318b207b3..a76595c5f148 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -159,6 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
         "riscv64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/628
         "powerpc64le-linux" # `#error "No support for PPC64"`
       ];
+      mainProgram = "lua";
       maintainers = with maintainers; [
         thoughtpolice
         smironov
