From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-fastly-exporter: 10.4.0 -> 10.5.0
Date: Sat, 12 Dec 2026 02:55:42 +0000
Message-ID: <601143.patch.51958f16f093@nixpkgs.nixlore.dev>
In-Reply-To: <601143@nixpkgs.nixlore.dev>
References: <601143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601143/commits/51958f16f0934e571b0f1943eada28d34cfe891c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-fastly-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
index 41014f71c15f..349ca3115b83 100644
--- a/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "fastly-exporter";
-  version = "10.4.0";
+  version = "10.5.0";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "fastly-exporter";
     rev = "v${version}";
-    hash = "sha256-oqrCqT067lx6RbIBOHsKTJVzHyrCHI1dJmmOO8GgqGg=";
+    hash = "sha256-ISBlNsyVUK46qL7gZ8w5uAq3HnggEEiVjIwBKmg5vWI=";
   };
 
-  vendorHash = "sha256-O5FDjG01YozioA7EXfqY1q1DMmUuHQIkdp+egoJNg3A=";
+  vendorHash = "sha256-2B/40aDmXc1SEDOCYjxd3dCKDe68gguNQYJhlEn2J+0=";
 
   passthru.tests = {
     inherit (nixosTests.prometheus-exporters) fastly;
