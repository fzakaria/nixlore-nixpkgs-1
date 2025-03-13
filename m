From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grafana-alloy: 1.7.3 -> 1.7.4
Date: Thu, 13 Mar 2025 15:50:57 +0000
Message-ID: <389538.patch.81f2c4865f3b@nixpkgs.nixlore.dev>
In-Reply-To: <389538@nixpkgs.nixlore.dev>
References: <389538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389538/commits/81f2c4865f3bacb057903d3c5d030cc102f7031e
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/alloy/releases/tag/v1.7.4

diff: https://github.com/grafana/alloy/compare/v1.7.3...v1.7.4
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index e3ebda03d338..19f9cbed4179 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -17,13 +17,13 @@
 
 buildGoModule rec {
   pname = "grafana-alloy";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "alloy";
     tag = "v${version}";
-    hash = "sha256-m8QJ0UWotPIa4wQ1JUzFFV4BtFuhh4Y+j2WWi2yE3ik=";
+    hash = "sha256-vMNh7tvRYGJRRWcLePBbNlUU2qVNtKhOSwsfB1dWWRA=";
   };
 
   proxyVendor = true;
