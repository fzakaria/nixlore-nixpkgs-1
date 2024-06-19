From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/ta/talecast/package.nix
Date: Wed, 19 Jun 2024 21:00:08 +0000
Message-ID: <321113.patch.3886e69ac360@nixpkgs.nixlore.dev>
In-Reply-To: <321113@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113/commits/3886e69ac360c0683b4b157e376d61a56bd8598c
X-GitHub-Login: confusedalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talecast/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/talecast/package.nix b/pkgs/by-name/ta/talecast/package.nix
index fed102fea9a2..ae6cbd7df4a7 100644
--- a/pkgs/by-name/ta/talecast/package.nix
+++ b/pkgs/by-name/ta/talecast/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   openssl,
   nix-update-script,
+  stdenv,
   testers,
   talecast
 }:
