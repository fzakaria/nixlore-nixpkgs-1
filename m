From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ols: 0-unstable-2024-05-22 -> 0-unstable-2024-06-04
Date: Tue, 04 Jun 2024 19:11:04 +0000
Message-ID: <317272.patch.272895a00c7e@nixpkgs.nixlore.dev>
In-Reply-To: <317272@nixpkgs.nixlore.dev>
References: <317272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317272/commits/272895a00c7eeaba303f2ca887e7ca0ea8eac83f
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ols/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
index 2823cdc3b45a..af950773c06d 100644
--- a/pkgs/development/tools/ols/default.nix
+++ b/pkgs/development/tools/ols/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "ols";
-  version = "0-unstable-2024-05-22";
+  version = "0-unstable-2024-06-04";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
-    rev = "a2f333bfbdd187aa7463ae230f7a617f6bccb611";
-    hash = "sha256-sM8UkfuzQib0L8mUhmtVZAjbZKA07aY2YLvooj3zdc0=";
+    rev = "5805fd0b688446eeb23528497972b9f934208f1a";
+    hash = "sha256-zvojGIxMGawddWx5vnBQMTybz+jL9LXfaShbof7wwq0=";
   };
 
   passthru.updateScript = unstableGitUpdater {
