From: "huangyi" <huang@crypto.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] top packages
Date: Wed, 19 Jun 2024 09:27:11 +0000
Message-ID: <320980.patch.4aae9b3e4944@nixpkgs.nixlore.dev>
In-Reply-To: <320980@nixpkgs.nixlore.dev>
References: <320980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320980/commits/4aae9b3e49443977aee55be550bfc7812da03a89
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42562f4c3244..466060359ac8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1877,6 +1877,8 @@ self: super: with self; {
 
   cachetools = callPackage ../development/python-modules/cachetools { };
 
+  asyncache = callPackage ../development/python-modules/asyncache { };
+
   cachey = callPackage ../development/python-modules/cachey { };
 
   cachier = callPackage ../development/python-modules/cachier { };
@@ -6215,6 +6217,8 @@ self: super: with self; {
 
   jsonpath-ng = callPackage ../development/python-modules/jsonpath-ng { };
 
+  python-jsonpath = callPackage ../development/python-modules/python-jsonpath { };
+
   jsonpickle = callPackage ../development/python-modules/jsonpickle { };
 
   jsonpointer = callPackage ../development/python-modules/jsonpointer { };
@@ -6500,6 +6504,8 @@ self: super: with self; {
 
   kubernetes = callPackage ../development/python-modules/kubernetes { };
 
+  kr8s = callPackage ../development/python-modules/kr8s { };
+
   kurbopy = callPackage ../development/python-modules/kurbopy { };
 
   l18n = callPackage ../development/python-modules/l18n { };
