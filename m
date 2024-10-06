From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-web: Adopt
Date: Sun, 06 Oct 2024 23:10:05 +0000
Message-ID: <346961.patch.73b71abc9f90@nixpkgs.nixlore.dev>
In-Reply-To: <346961@nixpkgs.nixlore.dev>
References: <346961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346961/commits/73b71abc9f90fb9524a9fd35833e6547a58ff4ec
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-web/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-web/default.nix b/pkgs/development/tools/rust/cargo-web/default.nix
index b5da3fdb7f0d..ace033d6a114 100644
--- a/pkgs/development/tools/rust/cargo-web/default.nix
+++ b/pkgs/development/tools/rust/cargo-web/default.nix
@@ -50,6 +50,6 @@ rustPlatform.buildRustPackage rec {
       asl20 # or
       mit
     ];
-    maintainers = with maintainers; [ kevincox ];
+    maintainers = with maintainers; [ clevor ];
   };
 }
