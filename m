From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-faster-whisper: set mainProgram
Date: Wed, 22 Jan 2025 11:43:52 +0000
Message-ID: <375798.patch.dfc2a0f2a8f0@nixpkgs.nixlore.dev>
In-Reply-To: <375798@nixpkgs.nixlore.dev>
References: <375798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375798/commits/dfc2a0f2a8f04502f40c051bebdbea165db44ee8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wy/wyoming-faster-whisper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
index 745eb67313de..eed7fed90f28 100644
--- a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -43,5 +43,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/rhasspy/wyoming-faster-whisper";
     license = licenses.mit;
     maintainers = with maintainers; [ hexa ];
+    mainProgram = "wyoming-faster-whisper";
   };
 }
