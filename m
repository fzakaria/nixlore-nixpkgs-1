From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] systemd-netlogd: 1.4.3 -> 1.4.4
Date: Thu, 30 Jan 2025 16:14:48 +0000
Message-ID: <378047.patch.e930ada97ae8@nixpkgs.nixlore.dev>
In-Reply-To: <378047@nixpkgs.nixlore.dev>
References: <378047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378047/commits/e930ada97ae85d032e08aafa31174542c3c76b8c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/systemd/systemd-netlogd/compare/v1.4.3...v1.4.4

Changelog: https://github.com/systemd/systemd-netlogd/releases/tag/v1.4.4
(cherry picked from commit e7d2436eeb0db5a7b427b943dfe2df001f39f221)
---
 pkgs/by-name/sy/systemd-netlogd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/systemd-netlogd/package.nix b/pkgs/by-name/sy/systemd-netlogd/package.nix
index 65853d5cfddf..48df0f9dc0ba 100644
--- a/pkgs/by-name/sy/systemd-netlogd/package.nix
+++ b/pkgs/by-name/sy/systemd-netlogd/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "systemd-netlogd";
-  version = "1.4.3";
+  version = "1.4.4";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "systemd";
     repo = "systemd-netlogd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NwDmNrq2rLing5BQrSXoNDErcLK0Q8go9TN9zLSW5rE=";
+    hash = "sha256-Kgr6KZp2SSLG8xnqXNWsDgIa9rNnBGcN+TkuAbr+yAA=";
   };
 
   # Fixup a few installation paths
