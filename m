From: "Trim21" <trim21.me@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update default.nix
Date: Tue, 08 Oct 2024 20:23:46 +0000
Message-ID: <347340.patch.b4b5ae588de2@nixpkgs.nixlore.dev>
In-Reply-To: <347340@nixpkgs.nixlore.dev>
References: <347340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347340/commits/b4b5ae588de2d6c881e1954e91206bc121bfd9df
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-task/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
index 0e591e95ff0e..be3a20ab13bd 100644
--- a/pkgs/development/tools/go-task/default.nix
+++ b/pkgs/development/tools/go-task/default.nix
@@ -15,10 +15,10 @@ buildGoModule rec {
     owner = pname;
     repo = "task";
     rev = "refs/tags/v${version}";
-    hash = "sha256-mz/07DONaO3kCxOXEnvWglY0b9JXxCXjTrVIEbsbl98=";
+    hash = "sha256-B5o3oAey7zJg5JBf4GO69cLmVbnkKedkjWP108XRGR8=";
   };
 
-  vendorHash = "sha256-2M/FrXip0Tz0wguCd81qbBDW3XIJlAWwVzD+hIFm6sw=";
+  vendorHash = "sha256-P9J69WJ2C2xgdU9xydiaY8iSKB7ZfexLNYi7dyHDTIk=";
 
   patches = [
     # fix version resolution when passed in though ldflags
