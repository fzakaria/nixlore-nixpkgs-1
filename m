From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] levant: 0.3.3 -> 0.4.0
Date: Fri, 27 Jun 2025 01:50:00 +0000
Message-ID: <420400.patch.bfd5f799c15d@nixpkgs.nixlore.dev>
In-Reply-To: <420400@nixpkgs.nixlore.dev>
References: <420400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420400/commits/bfd5f799c15dfd2dbd236dd18b191c36c02bbd6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/levant/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/levant/package.nix b/pkgs/by-name/le/levant/package.nix
index b998742f1c45..f6785b35f44f 100644
--- a/pkgs/by-name/le/levant/package.nix
+++ b/pkgs/by-name/le/levant/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "levant";
-  version = "0.3.3";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "levant";
     rev = "v${version}";
-    sha256 = "sha256-pinrBLzBMptqzMMiQmZob6B5rNNyQsaEkuECFFyTkrw=";
+    sha256 = "sha256-XxdLN/z+mtiaAy6heRbj4kyIOeKbS9yb1xIZnIyfI3s=";
   };
 
-  vendorHash = "sha256-z3QoDcp7l3XUNo4xvgd6iD1Nw6cly2CoxjRtbo+IKQ0=";
+  vendorHash = "sha256-UJuAT02rYid2IESuABTDEAJiIBOfcyvH7ASOZfgTrZs=";
 
   # The tests try to connect to a Nomad cluster.
   doCheck = false;
