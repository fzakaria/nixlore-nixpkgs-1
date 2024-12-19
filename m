From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Also remove gcc as a parameter to my-env/default.nix
Date: Thu, 19 Dec 2024 18:53:53 +0000
Message-ID: <366611.patch.16b2a2fdca4b@nixpkgs.nixlore.dev>
In-Reply-To: <366611@nixpkgs.nixlore.dev>
References: <366611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366611/commits/16b2a2fdca4b9dad5830192a3d1b2918687b3516
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/my-env/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index 232ad8b1dab9..1f0e1decad87 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -66,7 +66,6 @@
   name,
   buildInputs ? [ ],
   propagatedBuildInputs ? [ ],
-  gcc ? stdenv.cc,
   extraCmds ? "",
   cleanupCmds ? "",
   shell ? "${pkgs.bashInteractive}/bin/bash --norc",
