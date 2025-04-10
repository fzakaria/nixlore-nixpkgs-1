From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome-secrets: 10.4 -> 11.0
Date: Thu, 10 Apr 2025 15:52:31 +0000
Message-ID: <397715.patch.0ce97be82d3d@nixpkgs.nixlore.dev>
In-Reply-To: <397715@nixpkgs.nixlore.dev>
References: <397715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397715/commits/0ce97be82d3d47f89618a507ac7ea574c11fcdcc
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/secrets/-/compare/10.4..11.0

Changelog: https://gitlab.gnome.org/World/secrets/-/releases/11.0
---
 pkgs/by-name/gn/gnome-secrets/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-secrets/package.nix b/pkgs/by-name/gn/gnome-secrets/package.nix
index 97f30f26bc83..b4e853fd1c09 100644
--- a/pkgs/by-name/gn/gnome-secrets/package.nix
+++ b/pkgs/by-name/gn/gnome-secrets/package.nix
@@ -19,15 +19,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gnome-secrets";
-  version = "10.4";
+  version = "11.0";
   format = "other";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "secrets";
-    rev = version;
-    hash = "sha256-FyBtw7Gkvd5XONkM7OVGxE+S5FpuUIl7KWLFHoQeoN4=";
+    tag = version;
+    hash = "sha256-FGSRxujj4CfWxVIEkXvu/gJvtJ7F8t1nQZxqD8EwwCg=";
   };
 
   nativeBuildInputs = [
@@ -73,6 +73,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Password manager for GNOME which makes use of the KeePass v.4 format";
     homepage = "https://gitlab.gnome.org/World/secrets";
+    changelog = "https://gitlab.gnome.org/World/secrets/-/releases/${version}";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
     maintainers = with maintainers; [ mvnetbiz ];
