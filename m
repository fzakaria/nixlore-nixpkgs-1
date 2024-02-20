From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trurl: 0.9 -> 0.10
Date: Tue, 20 Feb 2024 07:42:18 +0000
Message-ID: <290131.patch.769a9543e05f@nixpkgs.nixlore.dev>
In-Reply-To: <290131@nixpkgs.nixlore.dev>
References: <290131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290131/commits/769a9543e05f80b9d4babb4f139eac5079ee4f6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/trurl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
index b709c2a2b105..faa87fe9c3d6 100644
--- a/pkgs/tools/networking/trurl/default.nix
+++ b/pkgs/tools/networking/trurl/default.nix
@@ -2,20 +2,20 @@
 
 stdenv.mkDerivation rec {
   pname = "trurl";
-  version = "0.9";
+  version = "0.10";
 
   src = fetchFromGitHub {
     owner = "curl";
     repo = pname;
     rev = "${pname}-${version}";
-    hash = "sha256-R/7Saea84iqUICAAQz9zcfDLDud4uFedY2752xyg+oE=";
+    hash = "sha256-/eivtsxNzW6IlX08Zfnj06C1kdaaRs4yvqLlbBuo8ec=";
   };
 
   # The version number was forgotten to be updated for the release,
   # so do it manually in the meantime.
   # See https://github.com/curl/trurl/discussions/244#discussioncomment-7436369
   postPatch = ''
-    substituteInPlace version.h --replace 0.8 0.9
+    substituteInPlace version.h --replace 0.8 0.10
   '';
 
   outputs = [ "out" "dev" "man" ];
