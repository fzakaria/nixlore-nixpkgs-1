From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] i3pystatus: unstable-2020-06-12 -> 3.35-unstable-2024-06-13
Date: Fri, 19 Jul 2024 21:08:30 +0000
Message-ID: <328526.patch.aaf1ab05e35e@nixpkgs.nixlore.dev>
In-Reply-To: <328526@nixpkgs.nixlore.dev>
References: <328526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328526/commits/aaf1ab05e35edbfea4ba418823835e2b8513cf83
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
(cherry picked from commit c8c9033b06e46cd57910cf03eddefb5d0ac15936)
---
 pkgs/by-name/i3/i3pystatus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
index 57c4cf5dd291..375c6509ad26 100644
--- a/pkgs/by-name/i3/i3pystatus/package.nix
+++ b/pkgs/by-name/i3/i3pystatus/package.nix
@@ -10,14 +10,14 @@
 python3Packages.buildPythonApplication rec {
   # i3pystatus moved to rolling release:
   # https://github.com/enkore/i3pystatus/issues/584
-  version = "unstable-2020-06-12";
+  version = "3.35-unstable-2024-06-13";
   pname = "i3pystatus";
 
   src = fetchFromGitHub {
     owner = "enkore";
     repo = "i3pystatus";
-    rev = "dad5eb0c5c8a2ecd20c37ade4732586c6e53f44b";
-    sha256 = "18ygvkl92yr69kxsym57k1mc90asdxpz4b943i61qr0s4fc5n4mq";
+    rev = "f3c539ad78ad1c54fc36e8439bf3905a784ccb34";
+    sha256 = "3AGREY+elHQk8kaoFp8AHEzk2jNC/ICGYPh2hXo2G/w=";
   };
 
   nativeBuildInputs = [
