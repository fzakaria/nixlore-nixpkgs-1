From: "schokotets" <schokotets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debootstrap: add mount to bin path
Date: Sat, 22 Mar 2025 19:08:39 +0000
Message-ID: <392180.patch.6a4c86d2b371@nixpkgs.nixlore.dev>
In-Reply-To: <392180@nixpkgs.nixlore.dev>
References: <392180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392180/commits/6a4c86d2b3711fcc4b205c5ed9688100356cb221
X-GitHub-Login: schokotets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debootstrap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/debootstrap/package.nix b/pkgs/by-name/de/debootstrap/package.nix
index ea3ec3fbb439..2249c20de5ff 100644
--- a/pkgs/by-name/de/debootstrap/package.nix
+++ b/pkgs/by-name/de/debootstrap/package.nix
@@ -37,6 +37,7 @@ let
     gnused
     gnutar
     gzip
+    mount
     perl
     util-linux
     wget
