From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] termsnap: migrate from deprecated cargoSha256 to cargoHash
Date: Tue, 23 Jul 2024 15:37:41 +0000
Message-ID: <329435.patch.9601d26f9e36@nixpkgs.nixlore.dev>
In-Reply-To: <329435@nixpkgs.nixlore.dev>
References: <329435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329435/commits/9601d26f9e36a59ba98353b46d4d4955eee0f51c
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termsnap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termsnap/package.nix b/pkgs/by-name/te/termsnap/package.nix
index 55648f690d14..203b4d751e9a 100644
--- a/pkgs/by-name/te/termsnap/package.nix
+++ b/pkgs/by-name/te/termsnap/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-FTgbbiDlHXGjkv3a2TAxjAqdClWkuteyUrtjQ8fMSIs=";
   };
 
-  cargoSha256 = "sha256-hXlRkqcMHFEAnm883Q8sR8gcEbSNMutoJQsMW2M5wOY=";
+  cargoHash = "sha256-hXlRkqcMHFEAnm883Q8sR8gcEbSNMutoJQsMW2M5wOY=";
 
   meta = with lib; {
     description = "Create SVGs from terminal output";
