From: "bryanster" <45668775+bryanster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add available platforms
Date: Sun, 02 Feb 2025 17:07:13 +0000
Message-ID: <378877.patch.f97a8f1896a7@nixpkgs.nixlore.dev>
In-Reply-To: <378877@nixpkgs.nixlore.dev>
References: <378877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378877/commits/f97a8f1896a7a462fc72d30158509a40760f7fb9
X-GitHub-Login: bryanster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the prebuilt binary is only available for x86-64
---
 pkgs/by-name/ev/evilginx2/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evilginx2/package.nix b/pkgs/by-name/ev/evilginx2/package.nix
index a8807371c1f5..6686d3260c31 100644
--- a/pkgs/by-name/ev/evilginx2/package.nix
+++ b/pkgs/by-name/ev/evilginx2/package.nix
@@ -23,5 +23,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/kgretzky/evilginx2";
     license = licenses.bsd3;
     mainProgram = "evilginx";
+    platforms = with lib.platforms; [ "x86_64-linux" ];
   };
-}
\ No newline at end of file
+}
