From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedtest-go: 1.7.9 -> 1.7.10
Date: Fri, 20 Dec 2024 17:18:23 +0000
Message-ID: <366873.patch.ae0bec4dcd4c@nixpkgs.nixlore.dev>
In-Reply-To: <366873@nixpkgs.nixlore.dev>
References: <366873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366873/commits/ae0bec4dcd4c475d7e7000674dd0aee3c89c131a
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedtest-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/speedtest-go/package.nix b/pkgs/by-name/sp/speedtest-go/package.nix
index 316752d3b1fe..72b39e7e8456 100644
--- a/pkgs/by-name/sp/speedtest-go/package.nix
+++ b/pkgs/by-name/sp/speedtest-go/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule rec {
   pname = "speedtest-go";
-  version = "1.7.9";
+  version = "1.7.10";
 
   src = fetchFromGitHub {
     owner = "showwin";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-SFdUl06lCf+ObPZanEwvD2rSzPM0ia2J/XSuel5XGqg=";
+    hash = "sha256-w0gIyeoQP+MfA9Q2CD7+laABmSrJ9u836E+UIhJeWdk=";
   };
 
-  vendorHash = "sha256-wQqAX7YuxxTiMWmV9LRoXunGMMzs12UyHbf4VvbQF1E=";
+  vendorHash = "sha256-2z241HQOckNFvQWkxfjVVmmdFW4XevQBLj8huxYAheg=";
 
   excludedPackages = [ "example" ];
 
