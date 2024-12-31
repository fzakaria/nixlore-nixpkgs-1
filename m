From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.open-interpreter: fix build
Date: Tue, 31 Dec 2024 22:09:27 +0000
Message-ID: <369798.patch.43d9c292916b@nixpkgs.nixlore.dev>
In-Reply-To: <369798@nixpkgs.nixlore.dev>
References: <369798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369798/commits/43d9c292916b4f8d21bfda5cedecba3aae07cd39
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add `tiktoken` to `pythonRelaxDeps`

> Checking runtime dependencies for open_interpreter-0.3.6-py3-none-any.whl
> - tiktoken<0.8.0,>=0.7.0 not satisfied by version 0.8.0
---
 pkgs/development/python-modules/open-interpreter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/open-interpreter/default.nix b/pkgs/development/python-modules/open-interpreter/default.nix
index d771128a7903..dcd9ec37333c 100644
--- a/pkgs/development/python-modules/open-interpreter/default.nix
+++ b/pkgs/development/python-modules/open-interpreter/default.nix
@@ -53,6 +53,7 @@ buildPythonPackage rec {
     "google-generativeai"
     "psutil"
     "pynput"
+    "tiktoken"
     "yaspin"
   ];
 
