From: "Jan Likar" <jan.likar@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-clone: add janlikar to maintainers
Date: Tue, 27 Aug 2024 18:20:28 +0000
Message-ID: <337763.patch.54cbd6b32ec6@nixpkgs.nixlore.dev>
In-Reply-To: <337763@nixpkgs.nixlore.dev>
References: <337763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337763/commits/54cbd6b32ec60d88e183cf00071509ec732391a4
X-GitHub-Login: JanLikar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-clone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-clone/default.nix b/pkgs/development/tools/rust/cargo-clone/default.nix
index 6a8f432ecab7..a275ce98ebc1 100644
--- a/pkgs/development/tools/rust/cargo-clone/default.nix
+++ b/pkgs/development/tools/rust/cargo-clone/default.nix
@@ -36,6 +36,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/janlikar/cargo-clone";
     changelog = "https://github.com/janlikar/cargo-clone/blob/v${version}/CHANGELOG.md";
     license = with licenses; [ asl20 mit ];
-    maintainers = with maintainers; [ figsoda matthiasbeyer ];
+    maintainers = with maintainers; [ figsoda matthiasbeyer janlikar ];
   };
 }
