From: "Barry Moore" <chiroptical@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang_27: 27.0 -> 27.0.1
Date: Tue, 23 Jul 2024 15:06:21 +0000
Message-ID: <329427.patch.d297a17708f9@nixpkgs.nixlore.dev>
In-Reply-To: <329427@nixpkgs.nixlore.dev>
References: <329427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329427/commits/d297a17708f9379402be13d8e5a9ce01858595bb
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index a6c12ce197a6..bf392920d555 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "27.0";
-  sha256 = "sha256-YZWBLcpkm8B4sjoQO7I9ywXcmxXL+Dvq/JYsLsr7TO0=";
+  version = "27.0.1";
+  sha256 = "sha256-Lp6J9eq6RXDi0RRjeVO/CIa4h/m7/fwOp/y0u0sTdFQ=";
 }
