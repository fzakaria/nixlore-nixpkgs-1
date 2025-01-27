From: "Pablo Andres Dealbera" <dealberapablo07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell-gpt: add litellm in propagatedBuildInputs
Date: Mon, 27 Jan 2025 04:24:02 +0000
Message-ID: <377205.patch.63056df7dfb1@nixpkgs.nixlore.dev>
In-Reply-To: <377205@nixpkgs.nixlore.dev>
References: <377205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377205/commits/63056df7dfb139ab569cddd9e2b63d79e9d55b42
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shell-gpt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shell-gpt/package.nix b/pkgs/by-name/sh/shell-gpt/package.nix
index 87442def7299..3326a3301fd7 100644
--- a/pkgs/by-name/sh/shell-gpt/package.nix
+++ b/pkgs/by-name/sh/shell-gpt/package.nix
@@ -33,6 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     openai
     rich
     typer
+    litellm
   ];
 
   # Tests want to read the OpenAI API key from stdin
