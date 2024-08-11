From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] masklint: package is built from source
Date: Sun, 11 Aug 2024 16:10:31 +0000
Message-ID: <333939.patch.6dcdce3142f6@nixpkgs.nixlore.dev>
In-Reply-To: <333939@nixpkgs.nixlore.dev>
References: <333939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333939/commits/6dcdce3142f67b512d7166ce00323e5d68972bf0
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masklint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/masklint/package.nix b/pkgs/by-name/ma/masklint/package.nix
index cdbe973621a4..64f8bace2d8c 100644
--- a/pkgs/by-name/ma/masklint/package.nix
+++ b/pkgs/by-name/ma/masklint/package.nix
@@ -27,6 +27,7 @@ rustPlatform.buildRustPackage {
     description = "Lint your mask targets";
     homepage = "https://github.com/brumhard/masklint";
     license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
     maintainers = [ lib.maintainers.pinage404 ];
     mainProgram = "masklint";
   };
