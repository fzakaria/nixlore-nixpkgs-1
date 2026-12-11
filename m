From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttl: 0.26.0 -> 0.27.2
Date: Fri, 11 Dec 2026 12:13:09 +0000
Message-ID: <600762.patch.a3fd6a439a1a@nixpkgs.nixlore.dev>
In-Reply-To: <600762@nixpkgs.nixlore.dev>
References: <600762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600762/commits/a3fd6a439a1aee2a3c98807954d13a1aa97ec734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85ef2a36d6b1207a77713c8637cc56dfa372bed3)
---
 pkgs/by-name/tt/ttl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
index cc8893e5a02e..f47c38a073e1 100644
--- a/pkgs/by-name/tt/ttl/package.nix
+++ b/pkgs/by-name/tt/ttl/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ttl";
-  version = "0.26.0";
+  version = "0.27.2";
 
   src = fetchFromGitHub {
     owner = "lance0";
     repo = "ttl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j8KKCkL99VjoWQCV3C1I3ntSlhb3fh2XncnVcQSbH6c=";
+    hash = "sha256-aIpR8bcorYQUOGSDu51rzxO+6nyniDKOe1g3KLGo2aA=";
   };
 
-  cargoHash = "sha256-UV6CFxtnVbAKu0bbz0mZg8QxJqblJEp6ZnqKTj0qo7o=";
+  cargoHash = "sha256-k0OA0W2KseQt6rztE9Sbx8XImNuVcjGgTUFOaKZ9l98=";
 
   nativeBuildInputs = [
     installShellFiles
