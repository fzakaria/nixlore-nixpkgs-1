From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] auditd: format with nixfmt
Date: Wed, 04 Sep 2024 08:02:29 +0000
Message-ID: <339465.patch.0cb37347c6d7@nixpkgs.nixlore.dev>
In-Reply-To: <339465@nixpkgs.nixlore.dev>
References: <339465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339465/commits/0cb37347c6d7328bdec1c34a6c3a0e553812ccf7
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/auditd.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index cd377c66f86d..9ac7a53e9deb 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -1,6 +1,10 @@
-{ config, lib, pkgs, ... }:
-
 with lib;
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 {
   options.security.auditd.enable = mkEnableOption "the Linux Audit daemon";
