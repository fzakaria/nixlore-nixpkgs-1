From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] default.nix: some formatting issue
Date: Thu, 26 Dec 2024 17:08:35 +0000
Message-ID: <368381.patch.d6089d849688@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381/commits/d6089d84968870d8f9244be870bcda101f4ea00d
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniforge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
index 53264f52038a..82141227edd2 100644
--- a/pkgs/development/python-modules/miniforge/default.nix
+++ b/pkgs/development/python-modules/miniforge/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Conda-forge distribution with mamba";
     homepage = "https://github.com/conda-forge/miniforge";
-    license =  with licenses; [ bsd3 ];
+    license = with licenses; [ bsd3 ];
     platforms = platforms.unix;
     maintainers = with maintainers; [ qxrein ];
   };
