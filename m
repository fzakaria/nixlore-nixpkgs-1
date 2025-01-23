From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cast-text: nixfmt
Date: Thu, 23 Jan 2025 02:52:14 +0000
Message-ID: <375981.patch.407f54c86498@nixpkgs.nixlore.dev>
In-Reply-To: <375981@nixpkgs.nixlore.dev>
References: <375981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375981/commits/407f54c86498dede5094a85874519d44177a7325
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cast-text/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cast-text/package.nix b/pkgs/by-name/ca/cast-text/package.nix
index 4bb0eed6603e..5be3e948307c 100644
--- a/pkgs/by-name/ca/cast-text/package.nix
+++ b/pkgs/by-name/ca/cast-text/package.nix
@@ -1,24 +1,24 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule
+  buildGoModule,
 }:
 buildGoModule rec {
   pname = "cast-text";
   version = "0.1.3";
   src = fetchFromGitHub {
-    owner ="piqoni";
+    owner = "piqoni";
     repo = "cast-text";
     tag = "v${version}";
     hash = "sha256-PU0haunPF2iAHehRT76wHXsdv5oWiBH7xVJUkQbr4QU=";
   };
-  
+
   vendorHash = "sha256-rTrV8qzGHNNC8wTLJVerOHwFjjCGQmVuHOnBJxuYMAk=";
-  
+
   meta = {
     description = "Zero latency, easy-to-use full-text news terminal reader";
     homepage = "https://github.com/piqoni/cast-text";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ darwincereskax ];
   };
-}
\ No newline at end of file
+}
