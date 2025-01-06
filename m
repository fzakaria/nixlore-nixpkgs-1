From: "Guilherme Ananias" <iamguilhermeananias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] calibre: add missing lib parameters on linux derivation
Date: Mon, 06 Jan 2025 13:29:40 +0000
Message-ID: <371442.patch.fc66df5e90f9@nixpkgs.nixlore.dev>
In-Reply-To: <371442@nixpkgs.nixlore.dev>
References: <371442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371442/commits/fc66df5e90f90e5251c920a7a5ecd77a7377cd31
X-GitHub-Login: noghartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/linux.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre/linux.nix b/pkgs/by-name/ca/calibre/linux.nix
index 04c33e3c528c..cdc7eba648af 100644
--- a/pkgs/by-name/ca/calibre/linux.nix
+++ b/pkgs/by-name/ca/calibre/linux.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   pname,
   version,
   meta,
