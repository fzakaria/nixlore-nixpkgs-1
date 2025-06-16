From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] newcomputermodern: add `meta.changelog`
Date: Mon, 16 Jun 2025 10:46:54 +0000
Message-ID: <417208.patch.4e2e8acc1242@nixpkgs.nixlore.dev>
In-Reply-To: <417208@nixpkgs.nixlore.dev>
References: <417208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417208/commits/4e2e8acc1242894cb0a2a96eb96f848f21128b81
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, we should be able to get version-specific changelogs from
`https://git.gnu.org.ua/newcm.git/tree/README?h=${finalAttrs.version}`
However, as of upstream d553f56fa9df (slshapes+scshapes, 2025-03-12),
the README tracked by git is severely outdated, referring to version `5.1`
instead of `7.0.2`.
---
 pkgs/by-name/ne/newcomputermodern/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/newcomputermodern/package.nix b/pkgs/by-name/ne/newcomputermodern/package.nix
index 47dc34fef7ba..175529c1962d 100644
--- a/pkgs/by-name/ne/newcomputermodern/package.nix
+++ b/pkgs/by-name/ne/newcomputermodern/package.nix
@@ -42,6 +42,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Computer Modern fonts including matching non-latin alphabets";
     homepage = "https://ctan.org/pkg/newcomputermodern";
+    changelog = "https://mirrors.rit.edu/CTAN/fonts/newcomputermodern/README";
     # "The GUST Font License (GFL), which is a free license, legally
     # equivalent to the LaTeX Project Public License (LPPL), version 1.3c or
     # later." - GUST website
