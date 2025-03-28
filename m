From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] prometheus-node-cert-exporter: unpin Go builder
Date: Fri, 28 Mar 2025 14:36:40 +0000
Message-ID: <394017.patch.8a528b3fc8a3@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/8a528b3fc8a38cc7d8aedeeadb528b12d7703004
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix b/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix
index cde041771b29..13504c0f8f3b 100644
--- a/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  buildGo122Module,
+  buildGoModule,
   fetchFromGitHub,
-  nixosTests,
 }:
 
-buildGo122Module {
+buildGoModule {
   pname = "node-cert-exporter";
   version = "1.1.7-unstable-2024-12-26";
 
