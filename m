From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktop: 0.3.7 -> 0.4.1
Date: Sat, 05 Jul 2025 01:42:10 +0000
Message-ID: <422579.patch.8ca55bf6b324@nixpkgs.nixlore.dev>
In-Reply-To: <422579@nixpkgs.nixlore.dev>
References: <422579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422579/commits/8ca55bf6b324a14cfa9cc4f565245a67f31085fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kt/ktop/package.nix b/pkgs/by-name/kt/ktop/package.nix
index e14803723192..cd5a71fe615e 100644
--- a/pkgs/by-name/kt/ktop/package.nix
+++ b/pkgs/by-name/kt/ktop/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule rec {
   pname = "ktop";
-  version = "0.3.7";
+  version = "0.4.1";
   excludedPackages = [ ".ci" ];
 
   src = fetchFromGitHub {
     owner = "vladimirvivien";
     repo = "ktop";
     rev = "v${version}";
-    hash = "sha256-oxyEkDY53HjBgjWRajlcg+8Kx092lyLkPgOJleioO7o=";
+    hash = "sha256-5iFFYTZq5DcMYVnW90MKVDchVXzjXOPd5BeYcrqL9pQ=";
   };
 
-  vendorHash = "sha256-MLIcTHWo7lsqtAqH8naSvpS013t8KBVPRbch+CfeUNk=";
+  vendorHash = "sha256-qNrjyMMsFE2FmIJc46fYq08b3XFFZeLlspth5anjMm8=";
   ldflags = [
     "-s"
     "-w"
