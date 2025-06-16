From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfautomv: 0.6.2 -> 0.7.0
Date: Mon, 16 Jun 2025 16:41:47 +0000
Message-ID: <417278.patch.4ebee07260e1@nixpkgs.nixlore.dev>
In-Reply-To: <417278@nixpkgs.nixlore.dev>
References: <417278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417278/commits/4ebee07260e1f4a0ca85eb123b30b3b08ff2a064
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfautomv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tfautomv/package.nix b/pkgs/by-name/tf/tfautomv/package.nix
index 68b851ff5ae4..2f8732233263 100644
--- a/pkgs/by-name/tf/tfautomv/package.nix
+++ b/pkgs/by-name/tf/tfautomv/package.nix
@@ -6,19 +6,19 @@
 
 buildGoModule rec {
   pname = "tfautomv";
-  version = "0.6.2";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "busser";
     repo = "tfautomv";
     rev = "v${version}";
-    hash = "sha256-qUeIbHJqxGkt2esMm4w6fM52ZE16jWnxugVXxqBh1Qc=";
+    hash = "sha256-/bwCP8HViGQr3kLVQxHOg7bhNwe2D+wif96IdcHD4nk=";
   };
 
   # checks require unfree programs like terraform/terragrunt
   doCheck = false;
 
-  vendorHash = "sha256-BZ8IhVPxZTPQXBotFBrxV3dfwvst0te8R84I/urq3gY=";
+  vendorHash = "sha256-7BjytBX52xB8ThneBoSV6sEVcknQMs776D3nY7ckrBM=";
 
   ldflags = [
     "-s"
