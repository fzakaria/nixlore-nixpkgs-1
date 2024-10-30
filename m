From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivyterm: fix hash
Date: Wed, 30 Oct 2024 10:57:30 +0000
Message-ID: <352350.patch.4fe32ba1eb2c@nixpkgs.nixlore.dev>
In-Reply-To: <352350@nixpkgs.nixlore.dev>
References: <352350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352350/commits/4fe32ba1eb2c15b2867352f314a05edac0348e4b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivyterm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/iv/ivyterm/package.nix b/pkgs/by-name/iv/ivyterm/package.nix
index 7fe42f201b93..b5c7c26f09ce 100644
--- a/pkgs/by-name/iv/ivyterm/package.nix
+++ b/pkgs/by-name/iv/ivyterm/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage {
     owner = "Tomiyou";
     repo = "ivyterm";
     rev = "13ee76dfc88bc92807e328991c7a8586a5b13ac7";
-    hash = "sha256-vxDJwA+ZM3ROX9d1+o3cXj4LbaO9Wy5jFAVuAPOzCCI=";
+    hash = "sha256-RVHGDgaNYhR/eGTu4bhJvEfd14qFP+u8ApItVc00Bm8=";
   };
 
   cargoHash = "sha256-tdaI0diwRjqERmAiuKFhMw4AeqxgMq8YMsZWBjsmd0U=";
