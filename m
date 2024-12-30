From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ott: 0.33 -> 0.34
Date: Mon, 30 Dec 2024 14:00:19 +0000
Message-ID: <369405.patch.40d81647e99d@nixpkgs.nixlore.dev>
In-Reply-To: <369405@nixpkgs.nixlore.dev>
References: <369405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369405/commits/40d81647e99dd4e0106fd945460aa7321fc64f16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/ott/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ot/ott/package.nix b/pkgs/by-name/ot/ott/package.nix
index 12890101e612..a67c9fd0874e 100644
--- a/pkgs/by-name/ot/ott/package.nix
+++ b/pkgs/by-name/ot/ott/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ott";
-  version = "0.33";
+  version = "0.34";
 
   src = fetchFromGitHub {
     owner = "ott-lang";
     repo = "ott";
     rev = version;
-    hash = "sha256-GzeEiok5kigcmfqf/K/UxvlKkl55zy0vOyiRZ2HyMiE=";
+    hash = "sha256-S6EMQgEBrtXB9hTM7x6irZPsI9c9JHeuCk/9pcpQMNg=";
   };
 
   strictDeps = true;
