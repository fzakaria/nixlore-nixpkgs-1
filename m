From: "Kamil Zaripov" <zaripov-kamil@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftrace: add libpcap to the bpftrace dependencies
Date: Tue, 04 Feb 2025 13:08:39 +0000
Message-ID: <379343.patch.6344b660df73@nixpkgs.nixlore.dev>
In-Reply-To: <379343@nixpkgs.nixlore.dev>
References: <379343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379343/commits/6344b660df7354c53f26c2410c5ebaf7a26797a2
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftrace/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
index 4e648e80b5cb..311d9faa3dc7 100644
--- a/pkgs/by-name/bp/bpftrace/package.nix
+++ b/pkgs/by-name/bp/bpftrace/package.nix
@@ -8,6 +8,7 @@
   libbpf,
   libbfd,
   libopcodes,
+  libpcap,
   glibc,
   cereal,
   asciidoctor,
@@ -16,7 +17,6 @@
   flex,
   bison,
   util-linux,
-  fetchpatch,
   nixosTests,
 }:
 
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     libbpf
     libbfd
     libopcodes
+    libpcap
     cereal
     asciidoctor
   ];
