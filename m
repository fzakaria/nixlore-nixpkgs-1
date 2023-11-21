From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_087/100]_evolution:_3.49.3_=E2=86=92_3.50.0?=
Date: Tue, 21 Nov 2023 19:51:15 +0000
Message-ID: <269032.patch.864ebe5734c8@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/864ebe5734c878e92f0da430b48fa5827684e1b6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/evolution/-/compare/3.49.3...3.50.0

No build changes.

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 .../networking/mailreaders/evolution/evolution/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
index a6e4a32ce67e..315843eae107 100644
--- a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
+++ b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
@@ -44,11 +44,11 @@
 
 stdenv.mkDerivation rec {
   pname = "evolution";
-  version = "3.49.3";
+  version = "3.50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/evolution/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "CMcUFsH7+LAiTZxzYCpEUhjvGl/5nex8fTpB4MTlpxs=";
+    sha256 = "HrG3gFLK6+CtGmJABE82unjAiBNX6z5GIL8/J9lK3oo=";
   };
 
   nativeBuildInputs = [
