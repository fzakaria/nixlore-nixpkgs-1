From: "Sid Kshatriya" <sid.kshatriya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rr: remove redundant line in buildInputs from rr's derivation
Date: Thu, 16 Nov 2023 14:31:45 +0000
Message-ID: <267898.patch.dda6f61fd90d@nixpkgs.nixlore.dev>
In-Reply-To: <267898@nixpkgs.nixlore.dev>
References: <267898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267898/commits/dda6f61fd90d6e9dc5e95a13924298ec2a4132a1
X-GitHub-Login: sidkshatriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/rr/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/rr/default.nix b/pkgs/development/tools/analysis/rr/default.nix
index d5bcd116dc20..412b62593d27 100644
--- a/pkgs/development/tools/analysis/rr/default.nix
+++ b/pkgs/development/tools/analysis/rr/default.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config which makeWrapper ];
   buildInputs = [
     libpfm zlib python3Packages.python python3Packages.pexpect procps gdb capnproto
-    libpfm zlib python3Packages.python python3Packages.pexpect procps capnproto
   ];
   cmakeFlags = [
     "-Ddisable32bit=ON"
