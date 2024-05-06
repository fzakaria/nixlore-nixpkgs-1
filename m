From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wyoming-faster-whisper: relax faster-whisper constraint
Date: Mon, 06 May 2024 12:40:36 +0000
Message-ID: <309554.patch.37a0883b3769@nixpkgs.nixlore.dev>
In-Reply-To: <309554@nixpkgs.nixlore.dev>
References: <309554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309554/commits/37a0883b3769ffd426681afac14945d975d37750
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/wyoming/faster-whisper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/audio/wyoming/faster-whisper.nix b/pkgs/tools/audio/wyoming/faster-whisper.nix
index 6bebfd5bd630..563f2ce4562d 100644
--- a/pkgs/tools/audio/wyoming/faster-whisper.nix
+++ b/pkgs/tools/audio/wyoming/faster-whisper.nix
@@ -21,6 +21,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "faster-whisper"
     "wyoming"
   ];
 
