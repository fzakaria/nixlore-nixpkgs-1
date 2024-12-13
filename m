From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.systems.examples: add toolchain attrs
Date: Fri, 13 Dec 2024 23:58:29 +0000
Message-ID: <365057.patch.93200bdb1707@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057/commits/93200bdb1707f657550a442fb4be622a96a1b041
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 48 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index a3ac648dee18..550e4787803f 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -93,6 +93,12 @@ rec {
     libc = "bionic";
     useAndroidPrebuilt = false;
     useLLVM = true;
+    cc = "clang";
+    bintools = "llvm";
+    cxxlib = "libcxx";
+    cxxrtlib = "libcxxabi";
+    unwindlib = "libunwind";
+    rtlib = "compiler-rt";
   };
 
   pogoplug4 = {
@@ -370,6 +376,12 @@ rec {
     libc = "ucrt";
     rust.rustcTarget = "aarch64-pc-windows-gnullvm";
     useLLVM = true;
+    cc = "clang";
+    bintools = "llvm";
+    cxxlib = "libcxx";
+    cxxrtlib = "libcxxabi";
+    unwindlib = "libunwind";
+    rtlib = "compiler-rt";
   };
 
   # Target the MSVC ABI
@@ -388,11 +400,23 @@ rec {
   aarch64-freebsd = {
     config = "aarch64-unknown-freebsd";
     useLLVM = true;
+    cc = "clang";
+    bintools = "llvm";
+    cxxlib = "libcxx";
+    cxxrtlib = "libcxxabi";
+    unwindlib = "libunwind";
+    rtlib = "compiler-rt";
   };
 
   x86_64-freebsd = {
     config = "x86_64-unknown-freebsd";
     useLLVM = true;
+    cc = "clang";
+    bintools = "llvm";
+    cxxlib = "libcxx";
+    cxxrtlib = "libcxxabi";
+    unwindlib = "libunwind";
+    rtlib = "compiler-rt";
   };
 
   x86_64-netbsd = {
@@ -403,11 +427,23 @@ rec {
   x86_64-netbsd-llvm = {
     config = "x86_64-unknown-netbsd";
     useLLVM = true;
+    cc = "clang";
+    bintools = "llvm";
+    cxxlib = "libcxx";
+    cxxrtlib = "libcxxabi";
+    unwindlib = "libunwind";
+    rtlib = "compiler-rt";
   };
 
   x86_64-openbsd = {
     config = "x86_64-unknown-openbsd";
     useLLVM = true;
+    cc = "clang";
+    bintools = "llvm";
+    cxxlib = "libcxx";
+    cxxrtlib = "libcxxabi";
+    unwindlib = "libunwind";
+    rtlib = "compiler-rt";
   };
 
   #
@@ -417,12 +453,24 @@ rec {
   wasi32 = {
     config = "wasm32-unknown-wasi";
     useLLVM = true;
+    cc = "clang";
+    bintools = "llvm";
+    cxxlib = "libcxx";
+    cxxrtlib = "libcxxabi";
+    unwindlib = "libunwind";
+    rtlib = "compiler-rt";
   };
 
   wasm32-unknown-none = {
     config = "wasm32-unknown-none";
     rust.rustcTarget = "wasm32-unknown-unknown";
     useLLVM = true;
+    cc = "clang";
+    bintools = "llvm";
+    cxxlib = "libcxx";
+    cxxrtlib = "libcxxabi";
+    unwindlib = "libunwind";
+    rtlib = "compiler-rt";
   };
 
   # Ghcjs
