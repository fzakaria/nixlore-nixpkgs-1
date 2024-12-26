From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] Update default.nix
Date: Thu, 26 Dec 2024 17:08:41 +0000
Message-ID: <368381.patch.4e99293d5f3e@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381/commits/4e99293d5f3ee0370f0b8ebb49e1ee95c7e50cc6
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniforge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
index 303e3a05d2f6..5aa1a01c3b25 100644
--- a/pkgs/development/python-modules/miniforge/default.nix
+++ b/pkgs/development/python-modules/miniforge/default.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/conda-forge/miniforge";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ "qxrein" ];
+    maintainers = with maintainers; [ qxrein ];
   };
 }
