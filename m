From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 22 Dec 2023 10:57:29 +0000
Message-ID: <276029.patch.d962ecb3dc67@nixpkgs.nixlore.dev>
In-Reply-To: <276029@nixpkgs.nixlore.dev>
References: <276029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276029/commits/d962ecb3dc67bc82553321a4e8a757ab0cbf85fe
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/images/appimagetools.section.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/build-helpers/images/appimagetools.section.md b/doc/build-helpers/images/appimagetools.section.md
index d244f5499a19..4d00e49c397d 100644
--- a/doc/build-helpers/images/appimagetools.section.md
+++ b/doc/build-helpers/images/appimagetools.section.md
@@ -1,7 +1,7 @@
 # pkgs.appimageTools {#sec-pkgs-appimageTools}
 
 `pkgs.appimageTools` is a set of functions for extracting and wrapping [AppImage](https://appimage.org/) files.
-They are meant to be used if traditional packaging from source is infeasible, or it would take too long.
+They are meant to be used if traditional packaging from source is infeasible, or if it would take too long.
 To quickly run an AppImage file, `pkgs.appimage-run` can be used as well.
 
 ::: {.warning}
@@ -19,7 +19,7 @@ This means that you can pass the `extraInstallCommands` attribute, for example,
 
 ::: {.note}
 In the past, `appimageTools` provided both `wrapType1` and `wrapType2`, to be used depending on the type of AppImage that was being wrapped.
-However, since [early 2020](https://github.com/NixOS/nixpkgs/pull/81833) those were unified, meaning that both `wrapType1` and `wrapType2` have the same behaviour now.
+However, [those were unified early 2020](https://github.com/NixOS/nixpkgs/pull/81833), meaning that both `wrapType1` and `wrapType2` have the same behaviour now.
 :::
 
 :::{.example #ex-wrapping-appimage-from-github}
@@ -82,7 +82,7 @@ This is usually used in Nixpkgs to install extra files in addition to [wrapping]
 
 ::: {.note}
 In the past, `appimageTools` provided both `extractType1` and `extractType2`, to be used depending on the type of AppImage that was being extracted.
-However, since [early 2020](https://github.com/NixOS/nixpkgs/pull/81572) those were unified, meaning that both `extractType1` and `extractType2` have the same behaviour as `extract` now.
+However, [those were unified early 2020](https://github.com/NixOS/nixpkgs/pull/81572), meaning that both `extractType1` and `extractType2` have the same behaviour as `extract` now.
 :::
 
 :::{.example #ex-extracting-appimage}
