From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.notdeft: add license
Date: Wed, 17 Jul 2024 19:36:57 +0000
Message-ID: <328003.patch.31be87128a65@nixpkgs.nixlore.dev>
In-Reply-To: <328003@nixpkgs.nixlore.dev>
References: <328003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328003/commits/31be87128a6577f3f6e04bd7fa0a145a7581d0cf
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/notdeft/default.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix
index f3341c56f69c..c1735a3bd74f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix
@@ -65,6 +65,7 @@ melpaBuild {
     homepage = "https://tero.hasu.is/notdeft/";
     description = "Fork of Deft that uses Xapian as a search engine";
     maintainers = [ lib.maintainers.nessdoor ];
+    license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
   };
 }
