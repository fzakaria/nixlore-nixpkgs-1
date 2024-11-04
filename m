From: "Bert Peters" <bert@bertptrs.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geolite-legacy: reformat according to rfc
Date: Mon, 04 Nov 2024 16:26:52 +0000
Message-ID: <353668.patch.e395252057a9@nixpkgs.nixlore.dev>
In-Reply-To: <353668@nixpkgs.nixlore.dev>
References: <353668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353668/commits/e395252057a970084698e7204de03d890a7a0e2a
X-GitHub-Login: bertptrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/geolite-legacy/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/misc/geolite-legacy/default.nix b/pkgs/data/misc/geolite-legacy/default.nix
index 4a13731a3320..6cbf620388d9 100644
--- a/pkgs/data/misc/geolite-legacy/default.nix
+++ b/pkgs/data/misc/geolite-legacy/default.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchzip, zstd }:
+{
+  lib,
+  stdenv,
+  fetchzip,
+  zstd,
+}:
 
 stdenv.mkDerivation rec {
   pname = "geolite-legacy";
