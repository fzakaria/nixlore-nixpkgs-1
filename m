From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] long: add changelog
Date: Mon, 21 Apr 2025 20:08:15 +0000
Message-ID: <400615.patch.8f51d81fbb1a@nixpkgs.nixlore.dev>
In-Reply-To: <400615@nixpkgs.nixlore.dev>
References: <400615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400615/commits/8f51d81fbb1af9dafe0234b29990261a1818d4e5
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lo/lon/package.nix b/pkgs/by-name/lo/lon/package.nix
index 9bf790e13515..9e99925cb537 100644
--- a/pkgs/by-name/lo/lon/package.nix
+++ b/pkgs/by-name/lo/lon/package.nix
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Lock & update Nix dependencies";
     homepage = "https://github.com/nikstur/lon";
+    changelog = "https://github.com/nikstur/lon/blob/${version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [
       ma27
       nikstur
