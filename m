From: "mnv" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/servers/gemini/molly-brown/default.nix: fix trailing whitespace
Date: Sat, 26 Oct 2024 07:47:33 +0000
Message-ID: <351359.patch.788fb59ae105@nixpkgs.nixlore.dev>
In-Reply-To: <351359@nixpkgs.nixlore.dev>
References: <351359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351359/commits/788fb59ae105a97223d6b2af658659b89cb17092
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove trailing whitespace to satisfy nixpkgs-lint requirements.
---
 pkgs/servers/gemini/molly-brown/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/gemini/molly-brown/default.nix b/pkgs/servers/gemini/molly-brown/default.nix
index 133151991766..cff4fa414744 100644
--- a/pkgs/servers/gemini/molly-brown/default.nix
+++ b/pkgs/servers/gemini/molly-brown/default.nix
@@ -7,7 +7,7 @@
 buildGoModule rec {
   pname = "molly-brown";
   version = "unstable-2023-02-10";
-  
+
   src = fetchFromGitea {
     domain = "tildegit.org";
     owner = "solderpunk";
@@ -17,13 +17,12 @@ buildGoModule rec {
   };
 
   vendorHash = "sha256-czfHnXS9tf5vQQNXhWH7DStmhsorSc4Di/yZuv4LHRk=";
-  
+
   ldflags = [
     "-s"  # Omit symbol table and debug information
     "-w"  # Omit DWARF symbol table
   ];
 
-  # Ensure tests are run during build
   doCheck = true;
 
   passthru = {
