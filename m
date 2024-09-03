From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moarvm: no auto update
Date: Tue, 03 Sep 2024 11:25:40 +0000
Message-ID: <339235.patch.2cb1c91f1049@nixpkgs.nixlore.dev>
In-Reply-To: <339235@nixpkgs.nixlore.dev>
References: <339235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339235/commits/2cb1c91f1049f698d49a04f330e50ec4ca22e14b
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/moarvm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
index a42c4a49705a..e4b0da036233 100644
--- a/pkgs/development/interpreters/rakudo/moarvm.nix
+++ b/pkgs/development/interpreters/rakudo/moarvm.nix
@@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
   pname = "moarvm";
   version = "2024.06";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "moarvm";
     repo = "moarvm";
