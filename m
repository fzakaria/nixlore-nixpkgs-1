From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: 3007.1 -> 3007.4
Date: Sat, 14 Jun 2025 13:00:49 +0000
Message-ID: <416683.patch.d9bcd14f8724@nixpkgs.nixlore.dev>
In-Reply-To: <416683@nixpkgs.nixlore.dev>
References: <416683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416683/commits/d9bcd14f87243c21d34414da9532cbf03d6d9735
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/saltstack/salt/blob/3007.x/doc/topics/releases/3007.2.md
And https://docs.saltproject.io/en/latest/topics/releases/3007.3.html
And https://docs.saltproject.io/en/latest/topics/releases/3007.4.html

The last one (3007.4) fixes quite a few CVEs.

(cherry picked from commit 7c5a0fbf29bad8fc9449ae405243e6ae9c016bed)
---
 pkgs/by-name/sa/salt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/salt/package.nix b/pkgs/by-name/sa/salt/package.nix
index 7bf4fa6866df..a8846173a5ef 100644
--- a/pkgs/by-name/sa/salt/package.nix
+++ b/pkgs/by-name/sa/salt/package.nix
@@ -12,12 +12,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "salt";
-  version = "3007.1";
+  version = "3007.4";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-uTOsTLPksRGLRtraVcnMa9xvD5S0ySh3rsRLJcaijJo=";
+    hash = "sha256-T7e2RVlJaGUX3IlafFpC2SLgD9riXalUn3N+LiEB9K8=";
   };
 
   patches = [
