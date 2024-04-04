From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] radicle-cli: License changed from gpl3+ to asl20 OR mit
Date: Thu, 04 Apr 2024 11:03:53 +0000
Message-ID: <301511.patch.78d83e4b51b1@nixpkgs.nixlore.dev>
In-Reply-To: <301511@nixpkgs.nixlore.dev>
References: <301511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301511/commits/78d83e4b51b1c7668a8e335ceb0cd715395cd447
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/radicle-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
index a7b79f4c02c1..2a5201b25f69 100644
--- a/pkgs/applications/version-management/radicle-cli/default.nix
+++ b/pkgs/applications/version-management/radicle-cli/default.nix
@@ -68,7 +68,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Command-line tooling for Radicle, a decentralized code collaboration network";
     homepage = "https://radicle.xyz";
-    license = lib.licenses.gpl3Plus;
+    license = with lib.licenses; [ asl20 /* or */ mit ];
     maintainers = with lib.maintainers; [ amesgen ];
     platforms = lib.platforms.unix;
     mainProgram = "rad";
