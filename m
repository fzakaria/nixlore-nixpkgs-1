From: "Yuxuan Sun" <hjsdbb1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: sha256
Date: Mon, 09 Sep 2024 16:19:02 +0000
Message-ID: <340810.patch.dabe67ce76fc@nixpkgs.nixlore.dev>
In-Reply-To: <340810@nixpkgs.nixlore.dev>
References: <340810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340810/commits/dabe67ce76fc74aead5b7dbd89cff8fa457e93e1
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/CertiGraph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/CertiGraph/default.nix b/pkgs/development/coq-modules/CertiGraph/default.nix
index fbe0cf06e1fc..19172a8d581f 100644
--- a/pkgs/development/coq-modules/CertiGraph/default.nix
+++ b/pkgs/development/coq-modules/CertiGraph/default.nix
@@ -19,7 +19,7 @@ mkCoqDerivation {
     ] null;
   release."live" = {
     rev = "a2db4cf823730a104ddbde7f170627a47fc2f1b7";
-    sha256 = "sha256-Bg1f8RHwXhaX0Fu1hM++MMGwfUE27pRZEKX2Zs6UPvI=";
+    sha256 = "sha256-653Prxa1iKV/feHRLU0qrbAk00IUOZ8c16jZ5Z+Xkq8=";
   };
 
   propagatedBuildInputs = [ VST ];
