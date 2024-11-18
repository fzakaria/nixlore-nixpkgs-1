From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aseprite: 1.3.7 -> 1.3.11
Date: Mon, 18 Nov 2024 00:36:35 +0000
Message-ID: <356843.patch.bac0225525f2@nixpkgs.nixlore.dev>
In-Reply-To: <356843@nixpkgs.nixlore.dev>
References: <356843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356843/commits/bac0225525f2092b733ee2458cae54e35fc31faa
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aseprite/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 6aae1d237f64..66e8b53e505f 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -33,7 +33,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "aseprite";
-  version = "1.3.7";
+  version = "1.3.11";
 
   src = fetchFromGitHub {
     owner = "aseprite";
