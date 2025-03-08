From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapzap: 6.0.1.3 -> 6.0.1.8
Date: Sat, 08 Mar 2025 18:27:34 +0000
Message-ID: <388267.patch.92af82ab1fa9@nixpkgs.nixlore.dev>
In-Reply-To: <388267@nixpkgs.nixlore.dev>
References: <388267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388267/commits/92af82ab1fa9075390751f13e4f90ada48589918
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapzap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index 9df4cd831458..aaaf740314a7 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zapzap";
-  version = "6.0.1.3";
+  version = "6.0.1.8";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "rafatosta";
     repo = "zapzap";
     tag = version;
-    hash = "sha256-8F8BYQos05FHWSXO8Ok9oWQmQk3t+ZAS7xPKRzbmNb8=";
+    hash = "sha256-JsBKss/E3YQ85YqDdw4slN7uMssZ4l5HgbXSZW1AIZM=";
   };
 
   nativeBuildInputs = with python3Packages; [
