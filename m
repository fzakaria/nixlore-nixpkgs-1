From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igvm-tooling: 1.5.0-unstable-2024-06-06 -> igvm-1.5.0
Date: Sat, 14 Sep 2024 09:27:42 +0000
Message-ID: <341781.patch.a90bdf8d4d93@nixpkgs.nixlore.dev>
In-Reply-To: <341781@nixpkgs.nixlore.dev>
References: <341781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341781/commits/a90bdf8d4d9349e08db955f8e16ec648e6ea9fdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igvm-tooling/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ig/igvm-tooling/package.nix b/pkgs/by-name/ig/igvm-tooling/package.nix
index 6cdc3e786a6c..6e8de4b04a8f 100644
--- a/pkgs/by-name/ig/igvm-tooling/package.nix
+++ b/pkgs/by-name/ig/igvm-tooling/package.nix
@@ -10,7 +10,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "igvm-tooling";
-  version = "1.5.0-unstable-2024-06-06";
+  version = "igvm-1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
