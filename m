From: "Adam Mitha" <amitha@qumulo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llm-gemini: 0.18.1 -> 0.19
Date: Tue, 06 May 2025 18:50:01 +0000
Message-ID: <404711.patch.76af601d2af4@nixpkgs.nixlore.dev>
In-Reply-To: <404711@nixpkgs.nixlore.dev>
References: <404711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404711/commits/76af601d2af4733d7a9a3091289e15f25f4f2e05
X-GitHub-Login: adammitha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-gemini/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-gemini/default.nix b/pkgs/development/python-modules/llm-gemini/default.nix
index 5dac4fe11d96..a506251e7850 100644
--- a/pkgs/development/python-modules/llm-gemini/default.nix
+++ b/pkgs/development/python-modules/llm-gemini/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage rec {
   pname = "llm-gemini";
-  version = "0.18.1";
+  version = "0.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-gemini";
     tag = version;
-    hash = "sha256-kQVqMB8uf8tT4lTbyvX5tByUzD2yO1h7hIDhUTycX2A=";
+    hash = "sha256-+Ax2NQkWzVTImlOzdcgkUNgVTZklHHQkKAV55DCBAP8=";
   };
 
   build-system = [
