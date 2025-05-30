From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jello: 1.6.0 -> 1.6.1
Date: Fri, 30 May 2025 12:47:17 +0000
Message-ID: <412329.patch.d7b803a68378@nixpkgs.nixlore.dev>
In-Reply-To: <412329@nixpkgs.nixlore.dev>
References: <412329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412329/commits/d7b803a68378c2ea569b9000436b00e76616f742
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jello/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jello/default.nix b/pkgs/development/python-modules/jello/default.nix
index bd945515fff8..27f52820f9d6 100644
--- a/pkgs/development/python-modules/jello/default.nix
+++ b/pkgs/development/python-modules/jello/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jello";
-  version = "1.6.0";
+  version = "1.6.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kellyjonbrazil";
     repo = "jello";
-    rev = "v${version}";
-    hash = "sha256-EN09Kcnw4HNT2roCoQyZkoHEfkM9qxqtneZPuBg46z4=";
+    tag = "v${version}";
+    hash = "sha256-RAQ04R1zDL9hk1q19GSFvdkxse5rJZXpboAondOoHEc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     description = "CLI tool to filter JSON and JSON Lines data with Python syntax";
     mainProgram = "jello";
     homepage = "https://github.com/kellyjonbrazil/jello";
-    changelog = "https://github.com/kellyjonbrazil/jello/blob/${src.rev}/CHANGELOG";
+    changelog = "https://github.com/kellyjonbrazil/jello/blob/${src.tag}/CHANGELOG";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
   };
