From: "Kourosh Tafreshi" <kourosh.tafreshi@coolbet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: 0.1.7 -> 0.1.9
Date: Tue, 14 Nov 2023 17:06:44 +0000
Message-ID: <267486.patch.d7d21e7f43f0@nixpkgs.nixlore.dev>
In-Reply-To: <267486@nixpkgs.nixlore.dev>
References: <267486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267486/commits/d7d21e7f43f074e51e3a1cdb0b72f86259b0d5fe
X-GitHub-Login: ktaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ollama/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index 30be00d72a15..a5c9e4b449a6 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "ollama";
-  version = "0.1.7";
+  version = "0.1.9";
 
   src = fetchFromGitHub {
     owner = "jmorganca";
     repo = "ollama";
     rev = "v${version}";
-    hash = "sha256-rzcuRU2qcYTMo/GxiSHwJYnvA9samfWlztMEhOGzbRg=";
+    hash = "sha256-pc3lDBh3e49k9PKe8cEvjcHvDuTyhRjTulxReRqqu7s=";
   };
 
   patches = [
@@ -30,7 +30,7 @@ buildGoModule rec {
       --subst-var-by llamaCppServer "${llama-cpp}/bin/llama-cpp-server"
   '';
 
-  vendorHash = "sha256-Qt5QVqRkwK61BJPVhFWtox6b9E8BpAIseNB0yhh+/90=";
+  vendorHash = "sha256-NrRj+YmsNgehxgPL/fzG4sH1CCt42KMkhpNyifiyDWM=";
 
   ldflags = [
     "-s"
