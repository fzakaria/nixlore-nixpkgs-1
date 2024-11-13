From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alist: add proxyVendor
Date: Wed, 13 Nov 2024 08:04:43 +0000
Message-ID: <355614.patch.05169e07a654@nixpkgs.nixlore.dev>
In-Reply-To: <355614@nixpkgs.nixlore.dev>
References: <355614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355614/commits/05169e07a654feb2fbb300bbdb907dda72d1e7c9
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jian-lin <me@linj.tech>
---
 pkgs/by-name/al/alist/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
index c9bbb2768ff4..b89eb1387968 100644
--- a/pkgs/by-name/al/alist/package.nix
+++ b/pkgs/by-name/al/alist/package.nix
@@ -33,7 +33,8 @@ buildGoModule rec {
     hash = "sha256-jHbWhjvHfgtdocuuELbOwrMzL8tOQfBVdH9MxasEwGo=";
   };
 
-  vendorHash = "sha256-qSbvb2/y5rdS/OCutNEcRDUQBCAgNudux8XDnY9TRSo=";
+  proxyVendor = true;
+  vendorHash = "sha256-Q5E86bNedXOqMKS3WrXicWg27vnjyGao0nE34Ws2l9E=";
 
   buildInputs = [ fuse ];
 
