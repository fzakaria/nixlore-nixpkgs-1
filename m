From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trurl: 0.14 -> 0.15.1
Date: Sat, 14 Sep 2024 15:30:48 +0000
Message-ID: <341861.patch.5ba756691ac3@nixpkgs.nixlore.dev>
In-Reply-To: <341861@nixpkgs.nixlore.dev>
References: <341861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341861/commits/5ba756691ac3bf970ec5c38c8feb5fd9261e101a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/trurl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
index eb05a666b42e..4e6cf705a741 100644
--- a/pkgs/tools/networking/trurl/default.nix
+++ b/pkgs/tools/networking/trurl/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "trurl";
-  version = "0.14";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "curl";
     repo = pname;
     rev = "${pname}-${version}";
-    hash = "sha256-BzsDvEsUntVwTPY/+kIKOhznDIabfioT2y4cofD+eTg=";
+    hash = "sha256-moSoNPlJez/oYAbNMcx9IvKtNuNSJaR97ZkSTCHVzMY=";
   };
 
   outputs = [ "out" "dev" "man" ];
