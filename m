From: "pathetic_lynx" <pathetic_lynx@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] perlPackages.MarpaR2: init at 8.000000
Date: Mon, 05 Feb 2024 18:53:17 +0000
Message-ID: <286549.patch.15623e8cfd4c@nixpkgs.nixlore.dev>
In-Reply-To: <286549@nixpkgs.nixlore.dev>
References: <286549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286549/commits/15623e8cfd4ccf804a3a0007b093ffb310063ca2
X-GitHub-Login: pathetic-lynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c6906056bbc9..527de10d3e8b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14646,6 +14646,22 @@ with self; {
     };
   };
 
+  MarpaR2 = buildPerlModule {
+    pname = "Marpa-R2";
+    version = "8.000000";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JK/JKEGL/Marpa-R2-8.000000.tar.gz";
+      sha256 = "56e694a7198ea0c81dd7de61a9c495f5a86426823b8f4b9c54ae460a84028fe8";
+    };
+    buildInputs = [ ConfigAutoConf ];
+    propagatedBuildInputs = [ HTMLParser PPI ];
+    meta = {
+      homepage = "http://savage.net.au/Marpa.html";
+      description = "Release 2 of Marpa";
+      license = lib.licenses.lgpl3Plus;
+    };
+  };
+
   MCE = buildPerlPackage {
     pname = "MCE";
     version = "1.889";
