From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sunxi-tools: unstable-2021-08-29 -> 0-unstable-2024-10-13
Date: Mon, 20 Jan 2025 07:06:37 +0000
Message-ID: <375258.patch.6dd552d926d1@nixpkgs.nixlore.dev>
In-Reply-To: <375258@nixpkgs.nixlore.dev>
References: <375258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375258/commits/6dd552d926d12bf32743e54579785d6b4641b5bc
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunxi-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
index eb92e3f342ce..1f7184dcc0f3 100644
--- a/pkgs/by-name/su/sunxi-tools/package.nix
+++ b/pkgs/by-name/su/sunxi-tools/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "sunxi-tools";
-  version = "unstable-2021-08-29";
+  version = "0-unstable-2024-10-13";
 
   src = fetchFromGitHub {
     owner = "linux-sunxi";
     repo = "sunxi-tools";
-    rev = "74273b671a3fc34048383c40c85c684423009fb9";
-    sha256 = "1gwamb64vr45iy2ry7jp1k3zc03q5sydmdflrbwr892f0ijh2wjl";
+    rev = "29d48c3c39d74200fb35b5750f99d06a4886bf2e";
+    sha256 = "sha256-IUgAM/wVHGbidJ2bfLcTIdXg7wxEjxCg1IA8FtDFpR4=";
   };
 
   nativeBuildInputs = [ pkg-config ];
