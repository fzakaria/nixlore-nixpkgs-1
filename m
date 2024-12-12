From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.libsysdecode: mark that it only produces a static library
Date: Thu, 12 Dec 2024 00:48:25 +0000
Message-ID: <364409.patch.77dca0fc1160@nixpkgs.nixlore.dev>
In-Reply-To: <364409@nixpkgs.nixlore.dev>
References: <364409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364409/commits/77dca0fc1160f3a432ae47ed96b0689509187c92
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix
index da78404e2a58..9d27a1577031 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix
@@ -11,4 +11,6 @@ mkDerivation {
   '';
 
   MK_TESTS = "no";
+
+  alwaysKeepStatic = true;
 }
