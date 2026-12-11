From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] defuddle: 0.19.6 -> 0.19.13
Date: Fri, 11 Dec 2026 17:31:31 +0000
Message-ID: <600921.patch.003de649e185@nixpkgs.nixlore.dev>
In-Reply-To: <600921@nixpkgs.nixlore.dev>
References: <600921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600921/commits/003de649e1855966788307272cf7d71a525ad321
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode:deepseek-v4.1-flash
---
 pkgs/by-name/de/defuddle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/defuddle/package.nix b/pkgs/by-name/de/defuddle/package.nix
index 1019db8116f0..03c9427b0fe6 100644
--- a/pkgs/by-name/de/defuddle/package.nix
+++ b/pkgs/by-name/de/defuddle/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "defuddle";
-  version = "0.19.6";
+  version = "0.19.13";
 
   src = fetchFromGitHub {
     owner = "kepano";
     repo = "defuddle";
     tag = version;
-    hash = "sha256-PmtS4ryoXapMaA0HAzdBaUl6dzeGnXa0rA0VLdC/VRQ=";
+    hash = "sha256-8Y2EJdttRZQBsalUjmpWPxkq9JmRbShhsauD3j8x7/g=";
   };
 
-  npmDepsHash = "sha256-Tr1GasXqqUEPMt6+fUjBatzymuaVjK49tsCw/ivtXCY=";
+  npmDepsHash = "sha256-yHBpI9+RIjv5wB20JznNlrKFxLa5d8Bm8CqTuSTfv0Y=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=^([0-9.]+)$" ];
