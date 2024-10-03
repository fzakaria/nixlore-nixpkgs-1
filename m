From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/34] python312Packages.open-interpreter: unpin google-generativeai
Date: Thu, 03 Oct 2024 02:49:43 +0000
Message-ID: <346048.patch.0ad3a9ef892f@nixpkgs.nixlore.dev>
In-Reply-To: <346048@nixpkgs.nixlore.dev>
References: <346048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346048/commits/0ad3a9ef892fd28382684cbb1e882e024de670a3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/open-interpreter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/open-interpreter/default.nix b/pkgs/development/python-modules/open-interpreter/default.nix
index 12e4cabb0768..d771128a7903 100644
--- a/pkgs/development/python-modules/open-interpreter/default.nix
+++ b/pkgs/development/python-modules/open-interpreter/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage rec {
   pythonRemoveDeps = [ "git-python" ];
 
   pythonRelaxDeps = [
+    "google-generativeai"
     "psutil"
     "pynput"
     "yaspin"
