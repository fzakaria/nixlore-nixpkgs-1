From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord: 2.2.1 -> 2.3.0
Date: Sat, 14 Sep 2024 00:45:15 +0000
Message-ID: <341697.patch.c4e4ca494461@nixpkgs.nixlore.dev>
In-Reply-To: <341697@nixpkgs.nixlore.dev>
References: <341697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341697/commits/c4e4ca49446170aedbad4ee63593c0e58f214c47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
index b79368bf0ff9..97c31704ba36 100644
--- a/pkgs/by-name/co/concord/package.nix
+++ b/pkgs/by-name/co/concord/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "concord";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "Cogmasters";
     repo = "concord";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-8k/W6007U1/s3vx03i1929a5RKZtpW/jOr4JDwmzwp8=";
+    hash = "sha256-yTFGRnhDzxU+dPeZbCWlm52gsmEgD2el+46c8XQBQng=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
