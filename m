From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seahub: 10.0.1 -> 10.0.2
Date: Sat, 03 Feb 2024 05:46:31 +0000
Message-ID: <285956.patch.f98be8400ac2@nixpkgs.nixlore.dev>
In-Reply-To: <285956@nixpkgs.nixlore.dev>
References: <285956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285956/commits/f98be8400ac278d8bb2b824331d3e5c3d367f450
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seahub/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
index 0e92e996aaa6..3c8823c593dc 100644
--- a/pkgs/applications/networking/seahub/default.nix
+++ b/pkgs/applications/networking/seahub/default.nix
@@ -14,14 +14,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "seahub";
-  version = "10.0.1";
+  version = "10.0.2";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seahub";
-    rev = "e8c02236c0eaca6dde009872745f089da4b77e6e"; # using a fixed revision because upstream may re-tag releases :/
-    sha256 = "sha256-7JXWKEFqCsC+ZByhvyP8AmDpajT3hpgyYDNUqc3wXyg=";
+    rev = "refs/tags/seafile-docs-${version}"; # using a fixed revision because upstream may re-tag releases :/
+    sha256 = "sha256-X/GsUVJTCPlrKN7fqt7u57U5/huB82cvEjh6MwH81Ac=";
   };
 
   patches = [
