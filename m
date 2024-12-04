From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 04 Dec 2024 08:03:22 +0000
Message-ID: <361688.patch.800a736bad98@nixpkgs.nixlore.dev>
In-Reply-To: <361688@nixpkgs.nixlore.dev>
References: <361688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361688/commits/800a736bad980274ff25c820193cc8dad6965fb9
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 05b561d2721f..49c31a76ed43 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -494,7 +494,7 @@ When using the `patches` parameter to `mkDerivation`, make sure the patch name c
 
 ### Fetching patches
 
-In the interest of keeping our maintenance burden and the size of nixpkgs to a minimum, patches already merged upstream or published elsewhere _should_ be retrieved using `fetchpatch`:
+In the interest of keeping our maintenance burden and the size of Nixpkgs to a minimum, patches already merged upstream or published elsewhere _should_ be retrieved using `fetchpatch`:
 
 ```nix
 {
@@ -512,14 +512,14 @@ If a patch is available online but does not cleanly apply, it can be modified in
 
 ### Vendoring patches
 
-In the following cases, a `.patch` file _should_ be added to `nixpkgs` repository, instead of retrieved:
+In the following cases, a `.patch` file _should_ be added to Nixpkgs repository, instead of retrieved:
 
-- solves problems unique to packaging in `nixpkgs`
+- solves problems unique to packaging in Nixpkgs
 - is already proposed upstream but not merged yet
 - cannot be fetched easily
 - has a high chance to disappear in the future due to unstable or unreliable URLs
 
-The latter avoid link rot when the upstream abandons, squashes or rebases their change, in which case the commit may get garbage-collected.
+The latter avoids link rot when the upstream abandons, squashes or rebases their change, in which case the commit may get garbage-collected.
 
 ```nix
 {
