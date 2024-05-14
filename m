From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keycloak.plugins.keycloak-metrics-spi: format with nixfmt-rfc-style
Date: Tue, 14 May 2024 17:20:36 +0000
Message-ID: <311702.patch.662f2cd21b25@nixpkgs.nixlore.dev>
In-Reply-To: <311702@nixpkgs.nixlore.dev>
References: <311702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311702/commits/662f2cd21b25165dc37ed46b465ffd1c26bf970c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/keycloak/keycloak-metrics-spi/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix b/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
index 509e6092c2ee..acd1750d8b52 100644
--- a/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
+++ b/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
@@ -1,5 +1,8 @@
-{ maven, lib, fetchFromGitHub }:
-
+{
+  maven,
+  lib,
+  fetchFromGitHub,
+}:
 let
   selectSystem =
     attrs:
