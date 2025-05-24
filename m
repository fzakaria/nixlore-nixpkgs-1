From: "backfire-monism-net" <dev@clearmail.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] majima: 0.5.0 -> 0.5.1
Date: Sat, 24 May 2025 21:09:28 +0000
Message-ID: <410627.patch.0d249125d13f@nixpkgs.nixlore.dev>
In-Reply-To: <410627@nixpkgs.nixlore.dev>
References: <410627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410627/commits/0d249125d13f3c4cf07a79a9a06790d7f4d73327
X-GitHub-Login: ufUNnxagpM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/majima/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/majima/package.nix b/pkgs/by-name/ma/majima/package.nix
index 69b3d37a5e5a..67ef20d5c259 100644
--- a/pkgs/by-name/ma/majima/package.nix
+++ b/pkgs/by-name/ma/majima/package.nix
@@ -5,17 +5,17 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "majima";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromSourcehut {
-    owner = "~cucumber-zoom";
+    owner = "~wq";
     repo = "majima";
-    rev = "0f32dceeaf09c082cf33ab31b40d3bfc45aaa6f8";
-    hash = "sha256-P5E0Wiy3mNPRCQ/bsIW4fG7LnPSPRXmW7pnbgl0/lBQ=";
+    rev = "630427fcd158ccbaafe8bc3f7368fa8577b03548";
+    hash = "sha256-znlJY/U7H+BvBM7n4IqE5x9ek1/QVxYkptsAnODz/Q0=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-bb3rg7vWRBSOPf0LM7avQQNlMjLiLFRtrGIfJbFWtHI=";
+  cargoHash = "sha256-I0txA41rmTZ3AHllRVsJzmZXbrm5+GSdd08EatxKCzk=";
 
   meta = {
     description = "Generate random usernames quickly and in various formats";
