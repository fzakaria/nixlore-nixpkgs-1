From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] ols: nightly-2023-07-09 -> nightly-2023-11-04
Date: Wed, 08 Nov 2023 12:58:53 +0000
Message-ID: <266265.patch.0448410430cc@nixpkgs.nixlore.dev>
In-Reply-To: <266265@nixpkgs.nixlore.dev>
References: <266265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266265/commits/0448410430cc62115a9fc8b9a92ea5042880ff88
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ols/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
index 8d5f477b5b62..4b8dcd447c43 100644
--- a/pkgs/development/tools/ols/default.nix
+++ b/pkgs/development/tools/ols/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation {
   pname = "ols";
-  version = "nightly-unstable-2023-11-04";
+  version = "nightly-2023-11-04";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
