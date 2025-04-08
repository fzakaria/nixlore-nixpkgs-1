From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [python312Packages.]private-gpt: fix by relaxing docx2txt dependency
Date: Tue, 08 Apr 2025 20:43:20 +0000
Message-ID: <397212.patch.3bc50ee7c74a@nixpkgs.nixlore.dev>
In-Reply-To: <397212@nixpkgs.nixlore.dev>
References: <397212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397212/commits/3bc50ee7c74ac045f94c8667514d66e6b37fa246
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/private-gpt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
index d814ad05ab5e..815964658c8c 100644
--- a/pkgs/development/python-modules/private-gpt/default.nix
+++ b/pkgs/development/python-modules/private-gpt/default.nix
@@ -44,6 +44,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "cryptography"
+    "docx2txt"
     "fastapi"
     "llama-index-core"
     "llama-index-readers-file"
