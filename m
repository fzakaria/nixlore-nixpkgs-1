From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodeinfo: fix tags (should be a list)
Date: Fri, 29 Nov 2024 03:04:25 +0000
Message-ID: <360030.patch.3afd26366a39@nixpkgs.nixlore.dev>
In-Reply-To: <360030@nixpkgs.nixlore.dev>
References: <360030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360030/commits/3afd26366a3983d5b6a515340348e5a6869b21e3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodeinfo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nodeinfo/package.nix b/pkgs/by-name/no/nodeinfo/package.nix
index 76577fd154c9..1d86aaa00226 100644
--- a/pkgs/by-name/no/nodeinfo/package.nix
+++ b/pkgs/by-name/no/nodeinfo/package.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
   };
 
   modRoot = "./cli";
-  tags = "extension";
+  tags = [ "extension" ];
   ldflags = [
     "-s"
     "-w"
