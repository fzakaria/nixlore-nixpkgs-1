From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_043/100]_evolution:_3.49.2_=E2=86=92_3.49.3?=
Date: Tue, 21 Nov 2023 19:50:31 +0000
Message-ID: <269032.patch.560ed6288625@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/560ed6288625cdf469f5d4eee43fc4ed3977f4b5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/evolution/-/compare/3.49.2...3.49.3

Declared libsecret dependency, already added by us:

https://github.com/GNOME/evolution/commit/d714c7c69d31e0be7a031a67ade88325e7e695a6

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 .../networking/mailreaders/evolution/evolution/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
index 6bd7f598f44b..a6e4a32ce67e 100644
--- a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
+++ b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
@@ -44,11 +44,11 @@
 
 stdenv.mkDerivation rec {
   pname = "evolution";
-  version = "3.49.2";
+  version = "3.49.3";
 
   src = fetchurl {
     url = "mirror://gnome/sources/evolution/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "bSEUEvlai9dU1X9NeZL6aRyjX+YZNRD6A+tmwJ4PAfU=";
+    sha256 = "CMcUFsH7+LAiTZxzYCpEUhjvGl/5nex8fTpB4MTlpxs=";
   };
 
   nativeBuildInputs = [
