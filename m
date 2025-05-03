From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-lts: 7.0.14 -> 7.0.15
Date: Sat, 03 May 2025 13:21:02 +0000
Message-ID: <403920.patch.847a70736dd1@nixpkgs.nixlore.dev>
In-Reply-To: <403920@nixpkgs.nixlore.dev>
References: <403920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403920/commits/847a70736dd10d4c87f5e2c5c8dadb1a1c397a3f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/src/commit/37d566bdb0498317665b4c5b006ce602fb6f78e7/release-notes-published/7.0.15.md
---
 pkgs/by-name/fo/forgejo/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index e89381e08b0b..ec77b4618ab4 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "7.0.14";
-  hash = "sha256-DtGJStiXuJl0m4K6+DNxsBBaj9dB4bEmMqpGS3WGPD4=";
+  version = "7.0.15";
+  hash = "sha256-0kwp15tXh0ETCa5rJt+n5CUMnhAUfsI9/f4IgreHzI0=";
   npmDepsHash = "sha256-R78/L6HS8pUNccrctBJ2E8ndS/RBHd+mTvl0JPoxr8Q=";
-  vendorHash = "sha256-18tJJ3dBVR9d7PFBRFtOVVtZAcdKucmbOTXHdk7U89s=";
+  vendorHash = "sha256-rPI6ZhqGP3Q1LsvTD2AGhtJjd5eqs9zK/o1S3XlQ5vw=";
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex"
