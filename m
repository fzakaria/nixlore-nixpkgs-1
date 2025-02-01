From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unstructured-api: add missing pypdfium2 dependency
Date: Sat, 01 Feb 2025 21:17:19 +0000
Message-ID: <378649.patch.e8a1eaac327c@nixpkgs.nixlore.dev>
In-Reply-To: <378649@nixpkgs.nixlore.dev>
References: <378649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378649/commits/e8a1eaac327ca5ab4286554c6221a3c7c2b25479
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python package was recently packaged for nixpkgs.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/servers/unstructured-api/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/unstructured-api/default.nix b/pkgs/servers/unstructured-api/default.nix
index 5f323fdd3053..96a5a15584d8 100644
--- a/pkgs/servers/unstructured-api/default.nix
+++ b/pkgs/servers/unstructured-api/default.nix
@@ -100,7 +100,7 @@ let
       pypandoc
       pyparsing
       pypdf
-      # pypdfium2
+      pypdfium2
       python-dateutil
       python-docx
       # python-iso639
