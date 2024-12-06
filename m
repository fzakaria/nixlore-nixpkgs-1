From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] komikku: add myself to maintainers
Date: Fri, 06 Dec 2024 18:29:33 +0000
Message-ID: <362524.patch.805d2a5479ab@nixpkgs.nixlore.dev>
In-Reply-To: <362524@nixpkgs.nixlore.dev>
References: <362524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362524/commits/805d2a5479abe4659534b76001f34bb05353bcf2
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komikku/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 4f366d298088..cdb2a4969747 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -112,6 +112,7 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://codeberg.org/valos/Komikku/releases/tag/v${version}";
     maintainers = with lib.maintainers; [
       chuangzhu
+      Gliczy
     ];
   };
 }
