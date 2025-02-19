From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] sl1-to-photon: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:42 +0000
Message-ID: <383487.patch.683a958ba529@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/683a958ba529e709cd1c6da526f708492e8fb04e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/applications/misc/sl1-to-photon/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/sl1-to-photon/default.nix b/pkgs/applications/misc/sl1-to-photon/default.nix
index f9bd5c9d0c1f..5c78d28b090e 100644
--- a/pkgs/applications/misc/sl1-to-photon/default.nix
+++ b/pkgs/applications/misc/sl1-to-photon/default.nix
@@ -31,7 +31,6 @@ buildPythonApplication rec {
   ];
 
   format = "setuptools";
-  dontUseSetuptoolsCheck = true;
 
   installPhase = ''
     install -D -m 0755 SL1_to_Photon.py $out/bin/${pname}
