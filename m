From: =?utf-8?q?Misty_De_M=C3=A9o?= <misty@axo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cargo-dist: add mistydemeo as maintainer
Date: Mon, 22 Jan 2024 17:54:20 +0000
Message-ID: <282962.patch.2cc6e04cd250@nixpkgs.nixlore.dev>
In-Reply-To: <282962@nixpkgs.nixlore.dev>
References: <282962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282962/commits/2cc6e04cd25035363ddf65fbdf39e963d79ac5a2
X-GitHub-Login: mistydemeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-dist/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-dist/default.nix b/pkgs/development/tools/rust/cargo-dist/default.nix
index c19b3f930cd8..3d6300132c3b 100644
--- a/pkgs/development/tools/rust/cargo-dist/default.nix
+++ b/pkgs/development/tools/rust/cargo-dist/default.nix
@@ -59,6 +59,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/axodotdev/cargo-dist";
     changelog = "https://github.com/axodotdev/cargo-dist/blob/${src.rev}/CHANGELOG.md";
     license = with licenses; [ asl20 mit ];
-    maintainers = with maintainers; [ figsoda matthiasbeyer ];
+    maintainers = with maintainers; [ figsoda matthiasbeyer mistydemeo ];
   };
 }
