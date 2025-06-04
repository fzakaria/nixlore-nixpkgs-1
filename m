From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ls-lint: 2.3.0 -> 2.3.1
Date: Wed, 04 Jun 2025 13:40:02 +0000
Message-ID: <413911.patch.5be9890c8f3a@nixpkgs.nixlore.dev>
In-Reply-To: <413911@nixpkgs.nixlore.dev>
References: <413911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413911/commits/5be9890c8f3a93f3f615174006db2e9b49ac313c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/ls-lint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/ls-lint/package.nix b/pkgs/by-name/ls/ls-lint/package.nix
index 2d6627d132b2..3a9d5445dfb7 100644
--- a/pkgs/by-name/ls/ls-lint/package.nix
+++ b/pkgs/by-name/ls/ls-lint/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "ls-lint";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "loeffel-io";
     repo = "ls-lint";
     rev = "v${version}";
-    sha256 = "sha256-QAUmQAa1gNS2LLyFmOsydOVKZoZMWzu9y7SgbIq1ESk=";
+    sha256 = "sha256-kwZvpZaiS58UFE+qncQ370E8bnEuzQACK0FOAYlJwV0=";
   };
 
-  vendorHash = "sha256-ZqQHxkeV+teL6+Be59GcDJTH9GhGTJnz+OHAeIC9I24=";
+  vendorHash = "sha256-XbYfHgpZCGv6w/55dGiFcYTQ36f0n3w8XwnC7wIUFro=";
 
   meta = with lib; {
     description = "Extremely fast file and directory name linter";
