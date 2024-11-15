From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] joincap: 0.10.2 -> 0.11.0
Date: Fri, 15 Nov 2024 02:20:01 +0000
Message-ID: <356060.patch.42a57bc240aa@nixpkgs.nixlore.dev>
In-Reply-To: <356060@nixpkgs.nixlore.dev>
References: <356060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356060/commits/42a57bc240aa4acdc51bd71f46b53e6df366f25e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joincap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/joincap/package.nix b/pkgs/by-name/jo/joincap/package.nix
index c37226a6f327..19d922b5d934 100644
--- a/pkgs/by-name/jo/joincap/package.nix
+++ b/pkgs/by-name/jo/joincap/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "joincap";
-  version = "0.10.2";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "assafmo";
     repo = "joincap";
     rev = "v${version}";
-    hash = "sha256-Xli9G/VkDWKkc+7mldmLfvigvPPcdcToc4e15uoadDQ=";
+    hash = "sha256-HvqtAno26ZSggiXbQpkw5ghxCrmmLb5uDdeSQ2QVeq0=";
   };
 
-  vendorHash = "sha256-YsLIbt3uiA1d08yIEhSRdep1+52AxRvbIzDHlhc5s7Y=";
+  vendorHash = "sha256-pIu/f7hpSUJG5az7sV9tlXJfIjVT37bTV49kTkR80ek=";
 
   buildInputs = [
     libpcap
