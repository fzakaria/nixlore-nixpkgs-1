From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy27: fix darwin hashes
Date: Sat, 17 May 2025 15:56:38 +0000
Message-ID: <408032.patch.764ea2e6e613@nixpkgs.nixlore.dev>
In-Reply-To: <408032@nixpkgs.nixlore.dev>
References: <408032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408032/commits/764ea2e6e613b2fafb64104abdda21afa0a479e7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index d738e391ea86..6fc14f034989 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -176,8 +176,8 @@
         {
           aarch64-linux = "sha256-qN9c4WUPR1aTP4eAhwyRoKQOfJhw10YpvyQTkry1wuM=";
           x86_64-linux = "sha256-nzSX+HszctF+RHNp4AFqS+yZprTSpZq6d0olv+Q1NHQ=";
-          aarch64-darwin = "sha256-gCJIc5sqzIwb5tlH8Zsy/A44wI4xKzXAXMf7IvEHCeQ=";
-          x86_64-darwin = "sha256-gtRgQhRmyBraSh2Z3y3xuLNTQbOXyF///lGkwwItCDM=";
+          aarch64-darwin = "sha256-hXMXLbN37ggxvyBJLN7pusTgsZTj3+i/fETuJXqCR2Y=";
+          x86_64-darwin = "sha256-4+GvHWrRXlHY0Z6jbhrGXEx5IxTMi43Fz3cexDU7UPg=";
         }
         .${stdenv.system};
       pythonVersion = "2.7";
