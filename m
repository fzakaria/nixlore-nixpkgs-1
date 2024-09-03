From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rakudo: no auto update
Date: Tue, 03 Sep 2024 11:25:39 +0000
Message-ID: <339235.patch.d2447c306edd@nixpkgs.nixlore.dev>
In-Reply-To: <339235@nixpkgs.nixlore.dev>
References: <339235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339235/commits/d2447c306eddb78a3d1bda91355fe365a9a11a55
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/rakudo/default.nix b/pkgs/development/interpreters/rakudo/default.nix
index 9381e8a15860..0a1ee9065a0a 100644
--- a/pkgs/development/interpreters/rakudo/default.nix
+++ b/pkgs/development/interpreters/rakudo/default.nix
@@ -4,6 +4,7 @@ stdenv.mkDerivation rec {
   pname = "rakudo";
   version = "2024.06";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "rakudo";
     repo = "rakudo";
