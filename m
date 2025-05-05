From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osc: 0.4.7 -> 0.4.8
Date: Mon, 05 May 2025 18:53:12 +0000
Message-ID: <404443.patch.333e4edcc134@nixpkgs.nixlore.dev>
In-Reply-To: <404443@nixpkgs.nixlore.dev>
References: <404443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404443/commits/333e4edcc1340c2fd4950f5fafc350d3d20e011a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/os/osc/package.nix b/pkgs/by-name/os/osc/package.nix
index 24078c23e5a8..e6f6e23cd7cb 100644
--- a/pkgs/by-name/os/osc/package.nix
+++ b/pkgs/by-name/os/osc/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "osc";
-  version = "0.4.7";
+  version = "0.4.8";
 
   src = fetchFromGitHub {
     owner = "theimpostor";
     repo = "osc";
     tag = "v${version}";
-    hash = "sha256-MfEBbYT99tEtlOMmdl3iq2d07KYsN1tu5tDRFW3676g=";
+    hash = "sha256-XVFNcQH4MFZKmuOD9b3t320/hE+s+3igjlyHBWGKr0Q=";
   };
 
-  vendorHash = "sha256-POtQWIjPObsfa3YZ1dLZgedZFUcc4HeTWjU20AucoKc=";
+  vendorHash = "sha256-k+4m9y7oAZqTr8S0zldJk5FeI3+/nN9RggKIfiyxzDI=";
 
   meta = {
     description = "Command line tool to access the system clipboard from anywhere using the ANSI OSC52 sequence";
