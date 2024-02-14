From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 14 Feb 2024 10:13:30 +0000
Message-ID: <288762.patch.18342d0adafd@nixpkgs.nixlore.dev>
In-Reply-To: <288762@nixpkgs.nixlore.dev>
References: <288762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288762/commits/18342d0adafd7d0a83970f4411de3912fdd02d56
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/fetchers.chapter.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 707aea346740..ad2378fd0e74 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -80,8 +80,8 @@ stdenv.mkDerivation {
 
 The main difference between `fetchurl` and `fetchzip` is in how they store the contents. `fetchurl` will store the unaltered contents of the URL within the Nix store. `fetchzip` on the other hand, will decompress the archive for you, making files and directories directly accessible in the future. `fetchzip` can only be used with archives. Despite the name, `fetchzip` is not limited to .zip files and can also be used with any tarball.
 
-Fetchurl parameters:
-- `downloadToTemp`: defaults to false. If true, saves the source to `$downloadedFile`, to be used in conjunction with `postFetch`...
+Additional parameters to `fetchurl`:
+- `downloadToTemp`: Defaults to `false`. If `true`, saves the source to `$downloadedFile`, to be used in conjunction with `postFetch`
 - `postFetch`: Shell code executed after the file has been fetched successfully. Use it for postprocessing, to check or transform the file.
 
 ## `fetchpatch` {#fetchpatch}
