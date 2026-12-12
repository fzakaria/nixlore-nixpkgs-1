From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nsd: enable strictDeps
Date: Sat, 12 Dec 2026 01:15:43 +0000
Message-ID: <601119.patch.5eea8c34b7f8@nixpkgs.nixlore.dev>
In-Reply-To: <601119@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119/commits/5eea8c34b7f896c754fbad44644b6dd3dd1acf4c
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index 9280191296e6..321c5c3110f9 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     protobufc
   ];
 
+  strictDeps = true;
   enableParallelBuilding = true;
 
   # Prevent the install script from copying nsd.conf.sample into /etc/nsd.
