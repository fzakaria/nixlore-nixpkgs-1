From: "Aaron Honeycutt" <aaronhoneycutt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-term: 0-unstable-2024-04-15 -> 0-unstable-2024-07-24
Date: Wed, 24 Jul 2024 15:29:08 +0000
Message-ID: <329685.patch.494948447d4a@nixpkgs.nixlore.dev>
In-Reply-To: <329685@nixpkgs.nixlore.dev>
References: <329685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329685/commits/494948447d4a4268f0eb34e081090928d6ef4207
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-term/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index b2bcf3ebccbc..849eb0ccbcf7 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -19,7 +19,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cosmic-term";
-  version = "unstable-2024-04-14";
+  version = "0-unstable-2024-07-24";
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = pname;
