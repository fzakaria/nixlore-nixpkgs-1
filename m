From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver: 22.2.2 -> 23.2.2
Date: Sat, 21 Oct 2023 03:11:32 +0000
Message-ID: <262442.patch.3b4b22780f09@nixpkgs.nixlore.dev>
In-Reply-To: <262442@nixpkgs.nixlore.dev>
References: <262442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262442/commits/3b4b22780f09e9809a97bb81a002bccbef559065
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dbeaver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index bd4504611758..96fe1ddae2bf 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -25,16 +25,16 @@ let
 in
 mavenJdk17.buildMavenPackage rec {
   pname = "dbeaver";
-  version = "22.2.2"; # When updating also update mvnHash
+  version = "23.2.2"; # When updating also update mvnHash
 
   src = fetchFromGitHub {
     owner = "dbeaver";
     repo = "dbeaver";
     rev = version;
-    hash = "sha256-TUdtrhQ1JzqZx+QNauNA1P/+WDSSeOGIgGX3SdS0JTI=";
+    hash = "sha256-7a4A0X4XMYJ1kj9Za/xUWhhkVEKHg4GteGgKOruU+as=";
   };
 
-  mvnHash = "sha256-ERZYDsPxp1YXteSmunFIgTGZUYqjZJhqrNytLnIUNBQ=";
+  mvnHash = "sha256-heWOdk/ovjSOUdlMMb1ZD5Mav2NYH8YjESTEWo9ytXk=";
   mvnParameters = "-P desktop,all-platforms";
 
   nativeBuildInputs = [
