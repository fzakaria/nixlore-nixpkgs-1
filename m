From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] gn: 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Mon, 23 Jun 2025 18:19:14 +0000
Message-ID: <419337.patch.b59bfde89d11@nixpkgs.nixlore.dev>
In-Reply-To: <419337@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337/commits/b59bfde89d116c180cc20962fdecbf40d92f8ce7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gn/gn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 752ada43ae1b..4c244f53e1b3 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -11,11 +11,11 @@
   version ?
     # This is a workaround for update-source-version to be able to update this
     let
-      _version = "0-unstable-2025-04-28";
+      _version = "0-unstable-2025-06-19";
     in
     _version,
-  rev ? "85cc21e94af590a267c1c7a47020d9b420f8a033",
-  hash ? "sha256-SYpWYvGGNLMZPR1LdKKgubbv+4QcxRw8EYp7cNI5wQQ=",
+  rev ? "97b68a0bb62b7528bc3491c7949d6804223c2b82",
+  hash ? "sha256-gwptzuirIdPAV9XCaAT09aM/fY7d6xgBU7oSu9C4tmE=",
 }:
 
 stdenv.mkDerivation {
