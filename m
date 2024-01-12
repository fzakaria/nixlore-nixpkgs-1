From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell_gpt: 1.0.1 -> 1.1.0
Date: Fri, 12 Jan 2024 11:30:19 +0000
Message-ID: <280478.patch.e52852c952d4@nixpkgs.nixlore.dev>
In-Reply-To: <280478@nixpkgs.nixlore.dev>
References: <280478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280478/commits/e52852c952d4df2271a3316008a89dec972179c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/llm/shell_gpt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/llm/shell_gpt/default.nix b/pkgs/tools/llm/shell_gpt/default.nix
index ed3f27633e81..e85cc84ea701 100644
--- a/pkgs/tools/llm/shell_gpt/default.nix
+++ b/pkgs/tools/llm/shell_gpt/default.nix
@@ -6,12 +6,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "shell_gpt";
-  version = "1.0.1";
+  version = "1.1.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-/rBD2n5IZzSeC5dmVQRZY8UrzUOkAEVHp8KwIfV1hec=";
+    sha256 = "sha256-sS+VMfYIVb/srGcP6/XWPc/5SAvWlzcRcw0K0PEF4xo=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
