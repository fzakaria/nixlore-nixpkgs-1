From: "Jose Cardoso" <65740649+asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terramate: 0.10.8 -> 0.11.3
Date: Tue, 22 Oct 2024 17:53:15 +0000
Message-ID: <350522.patch.7c1f13e7b5dc@nixpkgs.nixlore.dev>
In-Reply-To: <350522@nixpkgs.nixlore.dev>
References: <350522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350522/commits/7c1f13e7b5dcf70a4c5155df418a34919786974e
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terramate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terramate/package.nix b/pkgs/by-name/te/terramate/package.nix
index 477ef4db8b17..b11ceb273444 100644
--- a/pkgs/by-name/te/terramate/package.nix
+++ b/pkgs/by-name/te/terramate/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "terramate";
-  version = "0.10.8";
+  version = "0.11.3";
 
   src = fetchFromGitHub {
     owner = "terramate-io";
     repo = "terramate";
     rev = "v${version}";
-    hash = "sha256-fT1yuFFHI88wUXKguWZD+PHU4j3w5eda7kzCDn+Gg+o=";
+    hash = "sha256-EKOkuIFz496McIz6UJwmZaNmAacin9MlWWFY285iW80=";
   };
 
-  vendorHash = "sha256-kjzpXOoyTwjpYLBqDuB6Eup5Yzgej2U+HUo4z8V+cEI=";
+  vendorHash = "sha256-DuPIp+5HHMS787GT+ESroRknzsHDP1BFtNhFV41Aymk=";
 
   # required for version info
   nativeBuildInputs = [ git ];
