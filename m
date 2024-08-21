From: "Underknowledge" <Wagner.beccard+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] nixfmt Update redfish.nix
Date: Wed, 21 Aug 2024 12:50:17 +0000
Message-ID: <336321.patch.997b8eb76f5c@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/997b8eb76f5cfa7c86f103405c8a1c8272741fad
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/redfish.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/redfish.nix b/pkgs/servers/monitoring/prometheus/redfish.nix
index 2257de44e11f..6f35e926165b 100644
--- a/pkgs/servers/monitoring/prometheus/redfish.nix
+++ b/pkgs/servers/monitoring/prometheus/redfish.nix
@@ -1,4 +1,8 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
 
 buildGoModule rec {
   pname = "redfish-exporter";
