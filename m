From: "CrepeGoat" <awqatty.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oops
Date: Tue, 20 Aug 2024 03:25:08 +0000
Message-ID: <335975.patch.fc200ca48124@nixpkgs.nixlore.dev>
In-Reply-To: <335975@nixpkgs.nixlore.dev>
References: <335975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335975/commits/fc200ca4812467fbdc35ec05c2f93c16a2f7adc0
X-GitHub-Login: CrepeGoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghdl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghdl/package.nix b/pkgs/by-name/gh/ghdl/package.nix
index 5ea4cc9962bd..181647ca4e2e 100644
--- a/pkgs/by-name/gh/ghdl/package.nix
+++ b/pkgs/by-name/gh/ghdl/package.nix
@@ -122,6 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ lucus16 thoughtpolice ];
     platforms =
       lib.platforms.linux
-      ++ stdenv.optionals (backend == "mcode" || backend == "llvm") [ "x86_64-darwin" ];
+      ++ lib.optionals (backend == "mcode" || backend == "llvm") [ "x86_64-darwin" ];
   };
 })
