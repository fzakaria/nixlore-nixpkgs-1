From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-small: fix eval
Date: Sat, 20 Apr 2024 20:50:49 +0000
Message-ID: <305623.patch.d68481224a09@nixpkgs.nixlore.dev>
In-Reply-To: <305623@nixpkgs.nixlore.dev>
References: <305623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305623/commits/d68481224a09ce13d43305f60f15fc745e087639
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide nixpkgs.release-checks, which has been extracted out of the
tarball job into a dedicated one.
---
 nixos/release-small.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index d4de2fd8df4f..091c2b1f305b 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -81,6 +81,7 @@ in rec {
       php
       postgresql
       python
+      release-checks
       rsyslog
       stdenv
       subversion
