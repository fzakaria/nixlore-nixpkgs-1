From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kas: 4.5 -> 4.6
Date: Tue, 21 Jan 2025 21:03:18 +0000
Message-ID: <375636.patch.b61b33ae26ac@nixpkgs.nixlore.dev>
In-Reply-To: <375636@nixpkgs.nixlore.dev>
References: <375636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375636/commits/b61b33ae26ac672ca1709d6e3b76b5de92af307f
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kas/package.nix b/pkgs/by-name/ka/kas/package.nix
index 8e9b74062240..dd1eedf31c5a 100644
--- a/pkgs/by-name/ka/kas/package.nix
+++ b/pkgs/by-name/ka/kas/package.nix
@@ -8,13 +8,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "kas";
-  version = "4.5";
+  version = "4.6";
 
   src = fetchFromGitHub {
     owner = "siemens";
     repo = pname;
     tag = version;
-    hash = "sha256-J64yy2G8+5uT31Vpwhge5R7ZqId+NzE5ykXBHjc0qgQ=";
+    hash = "sha256-WSK9H3X6t4lgNk+PDGQgzYlheeclz9BjEQcHg7ktDZI=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
