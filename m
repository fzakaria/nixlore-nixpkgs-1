From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] erlang_25: 25.3.2.15 -> 25.3.2.16
Date: Fri, 03 Jan 2025 13:49:10 +0000
Message-ID: <370606.patch.55a7725b07de@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/55a7725b07deab9a702d1a39deb8d53674399914
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1670e92cea08e76a0a1ae26003ca7955c1e4277f)
---
 pkgs/development/interpreters/erlang/25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/25.nix b/pkgs/development/interpreters/erlang/25.nix
index d1c6e0aff3c9..dd2e5e945bb4 100644
--- a/pkgs/development/interpreters/erlang/25.nix
+++ b/pkgs/development/interpreters/erlang/25.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "25.3.2.15";
-  sha256 = "sha256-y1QZZ+W5jkAygTRtXVu6FyG4I98SGXXourDfPPlEfg8=";
+  version = "25.3.2.16";
+  sha256 = "sha256-fo2wRC+Yb5Tfw6dgDhHv77SFtFMYYKnAZqQSapkWkEw=";
 }
