From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanoboyadvance: Disable portable mode
Date: Mon, 22 Jul 2024 22:21:10 +0000
Message-ID: <329260.patch.3f7e98434210@nixpkgs.nixlore.dev>
In-Reply-To: <329260@nixpkgs.nixlore.dev>
References: <329260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329260/commits/3f7e98434210158f2aac76bbfb8253b8f8a1bcf9
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoboyadvance/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
index b973959bc82b..48b7430774ad 100644
--- a/pkgs/by-name/na/nanoboyadvance/package.nix
+++ b/pkgs/by-name/na/nanoboyadvance/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_SYSTEM_FMT" true)
     (lib.cmakeBool "USE_SYSTEM_TOML11" true)
     (lib.cmakeBool "USE_SYSTEM_UNARR" true)
+    (lib.cmakeBool "PORTABLE_MODE" false)
   ];
 
   meta = {
