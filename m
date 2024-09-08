From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Include libclang-rt in the FreeBSD bootstrap tools
Date: Sun, 08 Sep 2024 18:10:34 +0000
Message-ID: <340565.patch.423dc16f1a01@nixpkgs.nixlore.dev>
In-Reply-To: <340565@nixpkgs.nixlore.dev>
References: <340565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340565/commits/423dc16f1a01c398c09b4ea70b9804d11b6e653a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/bootstrap-tools-spurious.txt | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/stdenv/freebsd/bootstrap-tools-spurious.txt b/pkgs/stdenv/freebsd/bootstrap-tools-spurious.txt
index 074e1f15ed5f..b7d20c45ae43 100644
--- a/pkgs/stdenv/freebsd/bootstrap-tools-spurious.txt
+++ b/pkgs/stdenv/freebsd/bootstrap-tools-spurious.txt
@@ -149,7 +149,6 @@ lib/engines-3/capi.so
 lib/engines-3/devcrypto.so
 lib/engines-3/loader_attic.so
 lib/engines-3/padlock.so
-lib/freebsd/libclang_rt.builtins-x86_64.a
 lib/gawk/filefuncs.so
 lib/gawk/fnmatch.so
 lib/gawk/fork.so
