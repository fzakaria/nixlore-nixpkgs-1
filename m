From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nqp: no auto update
Date: Tue, 03 Sep 2024 11:25:41 +0000
Message-ID: <339235.patch.0cdec497e1ed@nixpkgs.nixlore.dev>
In-Reply-To: <339235@nixpkgs.nixlore.dev>
References: <339235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339235/commits/0cdec497e1ed9a54e3042105e2d41cc8865f56d9
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/nqp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/rakudo/nqp.nix b/pkgs/development/interpreters/rakudo/nqp.nix
index 9ceaba4446ad..499e7cda3e28 100644
--- a/pkgs/development/interpreters/rakudo/nqp.nix
+++ b/pkgs/development/interpreters/rakudo/nqp.nix
@@ -4,6 +4,7 @@ stdenv.mkDerivation rec {
   pname = "nqp";
   version = "2024.06";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "raku";
     repo = "nqp";
