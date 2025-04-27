From: "mike7d7" <mike7d7@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jftui: 0.7.2 -> 0.7.4
Date: Sun, 27 Apr 2025 23:55:42 +0000
Message-ID: <402400.patch.8206f2382456@nixpkgs.nixlore.dev>
In-Reply-To: <402400@nixpkgs.nixlore.dev>
References: <402400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402400/commits/8206f2382456f43b4ac36643c6bfe247b58bbd5a
X-GitHub-Login: mike7d7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jftui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jf/jftui/package.nix b/pkgs/by-name/jf/jftui/package.nix
index 7bc4cbb10639..fcd40cab52cb 100644
--- a/pkgs/by-name/jf/jftui/package.nix
+++ b/pkgs/by-name/jf/jftui/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "jftui";
-  version = "0.7.2";
+  version = "0.7.4";
 
   src = fetchFromGitHub {
     owner = "Aanok";
     repo = "jftui";
     rev = "v${version}";
-    sha256 = "sha256-w5DK9B3D3/9VExAQktigVPim33VfpoQPHUZefAS3pWQ=";
+    sha256 = "sha256-Tgiwhdo87uqVwpOvNXRdvFTfkbf9dfSNQDlGx29S2II=";
   };
 
   nativeBuildInputs = [
