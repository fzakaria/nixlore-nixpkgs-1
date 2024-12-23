From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imewlconverter: 3.1.1 -> 3.2.0
Date: Mon, 23 Dec 2024 13:33:37 +0000
Message-ID: <367643.patch.042199693264@nixpkgs.nixlore.dev>
In-Reply-To: <367643@nixpkgs.nixlore.dev>
References: <367643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367643/commits/042199693264c5dda92c942c5ef9c4001283a409
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imewlconverter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/imewlconverter/package.nix b/pkgs/by-name/im/imewlconverter/package.nix
index e2056a2c7164..d652ff4131d3 100644
--- a/pkgs/by-name/im/imewlconverter/package.nix
+++ b/pkgs/by-name/im/imewlconverter/package.nix
@@ -7,12 +7,12 @@
 
 buildDotnetModule {
   pname = "imewlconverter";
-  version = "3.1.1";
+  version = "3.2.0";
   src = fetchFromGitHub {
     owner = "studyzy";
     repo = "imewlconverter";
-    rev = "v3.1.1";
-    hash = "sha256-lrYqQWh+PZreJ6oJg+OCipiqUyfG/2moP/n+jR+Kcj8=";
+    rev = "v3.2.0";
+    hash = "sha256-7rKWbLbRCnMmJ9pwqMYZZZujyxbX84g4rFQ/Ms/R+uE=";
   };
 
   projectFile = "src/ImeWlConverterCmd/ImeWlConverterCmd.csproj";
