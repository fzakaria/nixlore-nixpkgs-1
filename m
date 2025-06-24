From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wiringpi: 3.10 -> 3.16
Date: Tue, 24 Jun 2025 06:46:32 +0000
Message-ID: <419466.patch.a6e883907839@nixpkgs.nixlore.dev>
In-Reply-To: <419466@nixpkgs.nixlore.dev>
References: <419466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419466/commits/a6e883907839ef0543d7b870a5d7346584a45889
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/WiringPi/WiringPi/releases/tag/3.16
Diff: https://github.com/WiringPi/WiringPi/compare/3.10...3.16
---
 pkgs/by-name/wi/wiringpi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wiringpi/package.nix b/pkgs/by-name/wi/wiringpi/package.nix
index 57d72b67bcbf..b57e32c5d1c5 100644
--- a/pkgs/by-name/wi/wiringpi/package.nix
+++ b/pkgs/by-name/wi/wiringpi/package.nix
@@ -7,12 +7,12 @@
 }:
 
 let
-  version = "3.10";
+  version = "3.16";
   srcAll = fetchFromGitHub {
     owner = "WiringPi";
     repo = "WiringPi";
-    rev = version;
-    sha256 = "sha256-OWR+yo+SnYaMd8J+ku9ettZi+rDHcHlGZCoucCiRkCI=";
+    tag = version;
+    hash = "sha256-NBHmRA+6Os6/IpW8behbgpVjtN8QF9gkffXU2ZVC8ts=";
   };
   mkSubProject =
     {
