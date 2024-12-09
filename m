From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket_7_9: mark insecure
Date: Mon, 09 Dec 2024 07:32:33 +0000
Message-ID: <363486.patch.3e05b92a43ba@nixpkgs.nixlore.dev>
In-Reply-To: <363486@nixpkgs.nixlore.dev>
References: <363486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363486/commits/3e05b92a43baa4b4a79e2faf753b6462885b0fb8
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/racket_7_9.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/racket/racket_7_9.nix b/pkgs/development/interpreters/racket/racket_7_9.nix
index 1446be8f2460..4ee6edbca0a9 100644
--- a/pkgs/development/interpreters/racket/racket_7_9.nix
+++ b/pkgs/development/interpreters/racket/racket_7_9.nix
@@ -145,6 +145,7 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
       "aarch64-linux"
     ];
+    knownVulnerabilities = [ "CVE-2021-32773" ];
     broken = stdenv.isDarwin; # No support yet for setting FFI lookup path
   };
 }
