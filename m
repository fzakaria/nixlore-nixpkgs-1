From: "znaniye" <134703788+znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fix
Date: Wed, 08 Nov 2023 12:58:48 +0000
Message-ID: <266265.patch.afc5e8a21917@nixpkgs.nixlore.dev>
In-Reply-To: <266265@nixpkgs.nixlore.dev>
References: <266265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266265/commits/afc5e8a21917ec7774dac66fd2b425fb52d38b17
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
