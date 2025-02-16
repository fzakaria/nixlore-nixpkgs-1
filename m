From: =?utf-8?q?Juan_D=C3=ADaz?= <3674588+JuanoD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: 1.31.0 -> 1.32.5
Date: Sun, 16 Feb 2025 23:41:28 +0000
Message-ID: <382691.patch.7b29ee9b5c40@nixpkgs.nixlore.dev>
In-Reply-To: <382691@nixpkgs.nixlore.dev>
References: <382691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382691/commits/7b29ee9b5c40e24403ff5803d98c43faf4156bd2
X-GitHub-Login: JuanoD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/moon/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
index 195821e8333f..f75d940fda28 100644
--- a/pkgs/development/tools/build-managers/moon/default.nix
+++ b/pkgs/development/tools/build-managers/moon/default.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "moon";
-  version = "1.31.0";
+  version = "1.32.5";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-2418rlM8WdQ2b4wrtUC+6yCgy+wxfApQTaVDPXbnvKo=";
+    tag = "v${version}";
+    hash = "sha256-WiH0qiH3XiWiZ9RnfrIEC1Cq0d08hmpYL4quoh3Xvj0=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-dnC5MsfwqZZeZsbf80KkigOYHuG3qpHRGBRH66oM0Q0=";
+  cargoHash = "sha256-l12QzGEsVvgAKGTA/4rq3LpcsU7GJINsxq2yGtycMPI=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
