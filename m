From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] komac: add HeitorAugustoLN as a maintainer
Date: Tue, 23 Jul 2024 19:17:44 +0000
Message-ID: <329482.patch.096a5c445057@nixpkgs.nixlore.dev>
In-Reply-To: <329482@nixpkgs.nixlore.dev>
References: <329482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329482/commits/096a5c44505765a35eefe8b40ec3b8bfa5efce30
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komac/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
index 53dcc93d7b14..20169092225e 100644
--- a/pkgs/by-name/ko/komac/package.nix
+++ b/pkgs/by-name/ko/komac/package.nix
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/russellbanks/Komac";
     changelog = "https://github.com/russellbanks/Komac/releases/tag/${src.rev}";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ kachick ];
+    maintainers = with maintainers; [ kachick HeitorAugustoLN ];
     mainProgram = "komac";
   };
 }
