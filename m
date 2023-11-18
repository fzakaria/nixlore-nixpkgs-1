From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/95] perlPackages.SubExporter: 0.990 -> 0.991
Date: Sat, 18 Nov 2023 21:38:13 +0000
Message-ID: <268374.patch.5efcbc6b83a3@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/5efcbc6b83a3dd70595db543c335f139b8ea6fe3
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 53fe081fd656..b3de204b29e7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23427,10 +23427,10 @@ with self; {
 
   SubExporter = buildPerlPackage {
     pname = "Sub-Exporter";
-    version = "0.990";
+    version = "0.991";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Sub-Exporter-0.990.tar.gz";
-      hash = "sha256-vGTsWgaGX5zGdiFcBqlEizoMizl0/7I6JPjirQkFRPw=";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Sub-Exporter-0.991.tar.gz";
+      hash = "sha256-KpVpXTXF0NU3On4UXJa5sBYRO3TpQRaDWsBUUMrk1EU=";
     };
     propagatedBuildInputs = [ DataOptList ];
     meta = {
