From: "mrfluffy" <53239525+mrfluffy-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ani-cli: 4.7 -> 4.8
Date: Wed, 07 Feb 2024 14:49:49 +0000
Message-ID: <287006.patch.0ef61a4a2fcc@nixpkgs.nixlore.dev>
In-Reply-To: <287006@nixpkgs.nixlore.dev>
References: <287006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287006/commits/0ef61a4a2fcc69668a35d98e494f08fbf82e0efc
X-GitHub-Login: mrfluffy-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: port19 <port19@port19.xyz>

Update default.nix
---
 pkgs/applications/video/ani-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index 375a930b0294..f4d174474df2 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -21,13 +21,13 @@ assert withMpv || withVlc || withIina;
 
 stdenvNoCC.mkDerivation rec {
   pname = "ani-cli";
-  version = "4.7";
+  version = "4.8";
 
   src = fetchFromGitHub {
     owner = "pystardust";
     repo = "ani-cli";
     rev = "v${version}";
-    hash = "sha256-Ll4bHKrDZukoQX35iiMI6rMSgiTC6wp7fHUnOMPagOA=";
+    hash = "sha256-vntCiWaONndjU622c1BoCoASQxQf/i7yO0x+70OxzPU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
