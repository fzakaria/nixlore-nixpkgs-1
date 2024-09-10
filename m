From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openasar: 0-unstable-2024-06-30 -> 0-unstable-2024-09-06
Date: Tue, 10 Sep 2024 07:20:03 +0000
Message-ID: <340944.patch.49b3783b10bf@nixpkgs.nixlore.dev>
In-Reply-To: <340944@nixpkgs.nixlore.dev>
References: <340944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340944/commits/49b3783b10bf3b7d95afa32169e32cc09dcdfd32
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openasar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index 2ba1fbddb1a2..5be7444013f1 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openasar";
-  version = "0-unstable-2024-06-30";
+  version = "0-unstable-2024-09-06";
 
   src = fetchFromGitHub {
     owner = "GooseMod";
     repo = "OpenAsar";
-    rev = "5c875eb048e96543f1ec711fae522ace5e4a836c";
-    hash = "sha256-dlf4X+2W2GfL2E46ZM35PqpcoKHoZ4fhroOCLpye1D0=";
+    rev = "f92ee8c3dc6b6ff9829f69a1339e0f82a877929c";
+    hash = "sha256-V2oZ0mQbX+DHDZfTj8sV4XS6r9NOmJYHvYOGK6X/+HU=";
   };
 
   postPatch = ''
