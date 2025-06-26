From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.openai-whisper: remove me from maintainers
Date: Thu, 26 Jun 2025 22:58:47 +0000
Message-ID: <420367.patch.b4b3ae49af4c@nixpkgs.nixlore.dev>
In-Reply-To: <420367@nixpkgs.nixlore.dev>
References: <420367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420367/commits/b4b3ae49af4c14438484de83c56d2ec284d9e6e7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai-whisper/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
index 3774bf9802cc..0c6e39ad44ec 100644
--- a/pkgs/development/python-modules/openai-whisper/default.nix
+++ b/pkgs/development/python-modules/openai-whisper/default.nix
@@ -81,9 +81,6 @@ buildPythonPackage rec {
     mainProgram = "whisper";
     homepage = "https://github.com/openai/whisper";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      hexa
-      MayNiklas
-    ];
+    maintainers = with lib.maintainers; [ MayNiklas ];
   };
 }
