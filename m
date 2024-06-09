From: "Philipp Jungkamp" <p.jungkamp@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-media-sdk: add pjungkamp to maintainers
Date: Sun, 09 Jun 2024 08:58:27 +0000
Message-ID: <318489.patch.56407ed69887@nixpkgs.nixlore.dev>
In-Reply-To: <318489@nixpkgs.nixlore.dev>
References: <318489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318489/commits/56407ed698879d14bfa8f7729cc8077d740d5d97
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/intel-media-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/intel-media-sdk/default.nix b/pkgs/development/libraries/intel-media-sdk/default.nix
index 3b5c982806f4..37c0e7253ad1 100644
--- a/pkgs/development/libraries/intel-media-sdk/default.nix
+++ b/pkgs/development/libraries/intel-media-sdk/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     description = "Intel Media SDK";
     mainProgram = "mfx-tracer-config";
     license = licenses.mit;
-    maintainers = with maintainers; [ midchildan ];
+    maintainers = with maintainers; [ midchildan pjungkamp ];
     platforms = [ "x86_64-linux" ];
   };
 }
