From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] restate: use equal delimiter for argument values
Date: Sat, 15 Feb 2025 19:20:42 +0000
Message-ID: <382395.patch.da353975de15@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395/commits/da353975de153733218515da10e09be97c44d90d
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index d0084e3060e8..0af310011295 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -95,8 +95,8 @@ rustPlatform.buildRustPackage rec {
 
   # Disable flaky tests, see: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2726541403
   checkFlags = [
-    "--skip replicated_loglet"
-    "--skip fast_forward_over_trim_gap"
+    "--skip=replicated_loglet"
+    "--skip=fast_forward_over_trim_gap"
   ];
 
   passthru = {
