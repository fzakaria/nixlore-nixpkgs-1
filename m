From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-interpreter: add missing dependencies
Date: Mon, 13 Nov 2023 16:46:01 +0000
Message-ID: <267245.patch.2e182d41d732@nixpkgs.nixlore.dev>
In-Reply-To: <267245@nixpkgs.nixlore.dev>
References: <267245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267245/commits/2e182d41d732104cab72dc7336f1a6c289af6818
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/llm/open-interpreter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/llm/open-interpreter/default.nix b/pkgs/tools/llm/open-interpreter/default.nix
index bba449acdc76..0b66df79b97d 100644
--- a/pkgs/tools/llm/open-interpreter/default.nix
+++ b/pkgs/tools/llm/open-interpreter/default.nix
@@ -28,6 +28,7 @@ python3.pkgs.buildPythonApplication {
     gitpython
     huggingface-hub
     inquirer
+    jinja2
     litellm
     openai
     # pyreadline3 # this is a windows deps
@@ -36,6 +37,7 @@ python3.pkgs.buildPythonApplication {
     rich
     six
     tiktoken
+    tokenizers
     tokentrim
     wget
     yaspin
