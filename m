From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hardinfo2: 2.2.7 -> 2.2.10
Date: Sat, 29 Mar 2025 13:46:00 +0000
Message-ID: <394327.patch.325155d9a064@nixpkgs.nixlore.dev>
In-Reply-To: <394327@nixpkgs.nixlore.dev>
References: <394327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394327/commits/325155d9a0645855091f4121faa5fb93b45130c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hardinfo2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index 1e2e9f23a381..f652731bff75 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAtrs: {
   pname = "hardinfo2";
-  version = "2.2.7";
+  version = "2.2.10";
 
   src = fetchFromGitHub {
     owner = "hardinfo2";
     repo = "hardinfo2";
     tag = "release-${finalAtrs.version}";
-    hash = "sha256-IIH2SH4Ph25VFx652RQFZX8rL0ZlwjjfVrb+txLF3Ks=";
+    hash = "sha256-Ea1uhzAQEn8oDvWslGzrqoI2yzVDGxwTqbthfKEkYyQ=";
   };
 
   nativeBuildInputs = [
