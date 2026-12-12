From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciidoctorj: 3.0.1 -> 3.1.0
Date: Sat, 12 Dec 2026 00:47:19 +0000
Message-ID: <601108.patch.1cb37f4942f8@nixpkgs.nixlore.dev>
In-Reply-To: <601108@nixpkgs.nixlore.dev>
References: <601108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601108/commits/1cb37f4942f8d0443a773209eaa6f61c5674c8a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciidoctorj/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asciidoctorj/package.nix b/pkgs/by-name/as/asciidoctorj/package.nix
index 71c270ba314e..8a38ea7f0de5 100644
--- a/pkgs/by-name/as/asciidoctorj/package.nix
+++ b/pkgs/by-name/as/asciidoctorj/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "asciidoctorj";
-  version = "3.0.1";
+  version = "3.1.0";
 
   src = fetchzip {
     url = "mirror://maven/org/asciidoctor/asciidoctorj/${finalAttrs.version}/asciidoctorj-${finalAttrs.version}-bin.zip";
-    hash = "sha256-LzmROgzHnUZaK6uKxMUoM9/3q1wmBDlU0THfOOdUgcY=";
+    hash = "sha256-fT5pb/VgTlA+8SwR1jpzbZYlbXecfuu6DUhMdD8etoU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
