From: "Chris Maniewski" <code@chmanie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moar: 1.27.2 -> 1.30.0
Date: Mon, 02 Dec 2024 13:57:17 +0000
Message-ID: <361096.patch.5189f3a28d1e@nixpkgs.nixlore.dev>
In-Reply-To: <361096@nixpkgs.nixlore.dev>
References: <361096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361096/commits/5189f3a28d1e58243f5dab66a9b7ab5b5e44b2ca
X-GitHub-Login: chmanie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moar/package.nix b/pkgs/by-name/mo/moar/package.nix
index ee5505215f20..f1aee260c750 100644
--- a/pkgs/by-name/mo/moar/package.nix
+++ b/pkgs/by-name/mo/moar/package.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "moar";
-  version = "1.27.2";
+  version = "1.30.0";
 
   src = fetchFromGitHub {
     owner = "walles";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-ZWAQrf4Y/Qse02T5Yt7byGXZheH1y7RvBsPP2xiF5Kw=";
+    hash = "sha256-fEJttsZt3pET1Xga8AYkLCX5aGkW23R2jGQvML3w+eo=";
   };
 
-  vendorHash = "sha256-Orgh0X/HPfaKvliUvTllhk72LkQ/O3Eh9N/38Cj4Rew=";
+  vendorHash = "sha256-J9u7LxzXk4npRyymmMKyN2ZTmhT4WwKjy0X5ITcHtoE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
