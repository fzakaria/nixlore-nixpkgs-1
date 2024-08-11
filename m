From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mdbook-yml-header: package is built from source
Date: Sun, 11 Aug 2024 16:10:35 +0000
Message-ID: <333939.patch.77b9ba2e7bc9@nixpkgs.nixlore.dev>
In-Reply-To: <333939@nixpkgs.nixlore.dev>
References: <333939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333939/commits/77b9ba2e7bc958d8514aebfe9528a878ea06af7d
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-yml-header/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/md/mdbook-yml-header/package.nix b/pkgs/by-name/md/mdbook-yml-header/package.nix
index 114c2ff7647e..e1323e598b2c 100644
--- a/pkgs/by-name/md/mdbook-yml-header/package.nix
+++ b/pkgs/by-name/md/mdbook-yml-header/package.nix
@@ -25,6 +25,7 @@ rustPlatform.buildRustPackage {
     description = "MdBook preprocessor for removing yml header within --- (front-matter)";
     homepage = "https://github.com/dvogt23/mdbook-yml-header";
     license = lib.licenses.mpl20;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
     mainProgram = "mdbook-yml-header";
     maintainers = [ lib.maintainers.pinage404 ];
   };
