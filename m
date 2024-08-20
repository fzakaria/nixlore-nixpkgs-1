From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad-unstable: 2024-07-24 -> 2024-08-17
Date: Tue, 20 Aug 2024 16:21:08 +0000
Message-ID: <336102.patch.587eb1d0b04c@nixpkgs.nixlore.dev>
In-Reply-To: <336102@nixpkgs.nixlore.dev>
References: <336102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336102/commits/587eb1d0b04c25f9fe50adf3f90c782b053d52db
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index b0881fe10e05..4e3237a68292 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -82,12 +82,12 @@ in
 # clang consume much less RAM than GCC
 clangStdenv.mkDerivation rec {
   pname = "openscad-unstable";
-  version = "2024-07-24";
+  version = "2024-08-17";
   src = fetchFromGitHub {
     owner = "openscad";
     repo = "openscad";
-    rev = "48f4430b12c29a95ab89ffdd8307205d7189421c";
-    hash = "sha256-A75JHmWVNlgURb5one5JFkztCrVff2RbyaDaObUp4ZY=";
+    rev = "a16ca2a670840cfecb76254967380385d4d573cb";
+    hash = "sha256-YadbrYaxxdVNejasFW0MbcYwjwTHHQbVjqen9PKEsYQ=";
     fetchSubmodules = true;
   };
   patches = [ ./test.diff ];
