From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] omso-*: remove dead code
Date: Fri, 20 Dec 2024 22:25:12 +0000
Message-ID: <366945.patch.1a7f2a633b1e@nixpkgs.nixlore.dev>
In-Reply-To: <366945@nixpkgs.nixlore.dev>
References: <366945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366945/commits/1a7f2a633b1ea07eb024030ed262c91df43f5e33
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmo-bsc/package.nix           | 4 ----
 pkgs/by-name/os/osmo-ggsn/package.nix          | 4 ----
 pkgs/by-name/os/osmo-hlr/package.nix           | 4 ----
 pkgs/by-name/os/osmo-mgw/package.nix           | 4 ----
 pkgs/by-name/os/osmo-msc/package.nix           | 4 ----
 pkgs/by-name/os/osmo-pcu/package.nix           | 4 ----
 pkgs/by-name/os/osmo-sgsn/package.nix          | 4 ----
 pkgs/by-name/os/osmo-sip-connector/package.nix | 4 ----
 8 files changed, 32 deletions(-)

diff --git a/pkgs/by-name/os/osmo-bsc/package.nix b/pkgs/by-name/os/osmo-bsc/package.nix
index 108753250f11..d4a8f0cfaf73 100644
--- a/pkgs/by-name/os/osmo-bsc/package.nix
+++ b/pkgs/by-name/os/osmo-bsc/package.nix
@@ -11,10 +11,6 @@
   osmo-mgw,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-bsc";
   version = "1.12.4";
diff --git a/pkgs/by-name/os/osmo-ggsn/package.nix b/pkgs/by-name/os/osmo-ggsn/package.nix
index 67322e9751a8..c7eb0c66551a 100644
--- a/pkgs/by-name/os/osmo-ggsn/package.nix
+++ b/pkgs/by-name/os/osmo-ggsn/package.nix
@@ -7,10 +7,6 @@
   libosmocore,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-ggsn";
   version = "1.12.0";
diff --git a/pkgs/by-name/os/osmo-hlr/package.nix b/pkgs/by-name/os/osmo-hlr/package.nix
index 2e58ebb6d2d9..c13c315d8fce 100644
--- a/pkgs/by-name/os/osmo-hlr/package.nix
+++ b/pkgs/by-name/os/osmo-hlr/package.nix
@@ -9,10 +9,6 @@
   sqlite,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-hlr";
   version = "1.8.0";
diff --git a/pkgs/by-name/os/osmo-mgw/package.nix b/pkgs/by-name/os/osmo-mgw/package.nix
index e1c6e296b5eb..acdd2c8e5ff6 100644
--- a/pkgs/by-name/os/osmo-mgw/package.nix
+++ b/pkgs/by-name/os/osmo-mgw/package.nix
@@ -9,10 +9,6 @@
   libosmoabis,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-mgw";
   version = "1.13.1";
diff --git a/pkgs/by-name/os/osmo-msc/package.nix b/pkgs/by-name/os/osmo-msc/package.nix
index 2444f1e5f462..fe7010c1bf18 100644
--- a/pkgs/by-name/os/osmo-msc/package.nix
+++ b/pkgs/by-name/os/osmo-msc/package.nix
@@ -14,10 +14,6 @@
   lksctp-tools,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-msc";
   version = "1.12.2";
diff --git a/pkgs/by-name/os/osmo-pcu/package.nix b/pkgs/by-name/os/osmo-pcu/package.nix
index 02f0fc4a6f71..c5a3b7cc8cdc 100644
--- a/pkgs/by-name/os/osmo-pcu/package.nix
+++ b/pkgs/by-name/os/osmo-pcu/package.nix
@@ -7,10 +7,6 @@
   libosmocore,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-pcu";
   version = "1.5.0";
diff --git a/pkgs/by-name/os/osmo-sgsn/package.nix b/pkgs/by-name/os/osmo-sgsn/package.nix
index f4c245b49934..4ab4578e0d1e 100644
--- a/pkgs/by-name/os/osmo-sgsn/package.nix
+++ b/pkgs/by-name/os/osmo-sgsn/package.nix
@@ -12,10 +12,6 @@
   c-ares,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-sgsn";
   version = "1.12.1";
diff --git a/pkgs/by-name/os/osmo-sip-connector/package.nix b/pkgs/by-name/os/osmo-sip-connector/package.nix
index 990967bd564a..d65fea2630c4 100644
--- a/pkgs/by-name/os/osmo-sip-connector/package.nix
+++ b/pkgs/by-name/os/osmo-sip-connector/package.nix
@@ -9,10 +9,6 @@
   glib,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-sip-connector";
   version = "1.7.0";
