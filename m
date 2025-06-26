From: "ryunix" <ryunix.net@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-generate-config: remove extra indentation in flake output
Date: Thu, 26 Jun 2025 16:04:10 +0000
Message-ID: <420274.patch.9feba7c2ffc8@nixpkgs.nixlore.dev>
In-Reply-To: <420274@nixpkgs.nixlore.dev>
References: <420274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420274/commits/9feba7c2ffc877ef3e2a87ec005271745c205114
X-GitHub-Login: ryunix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-generate-config.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 1038fadec37d..c2da16f2c436 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -691,7 +691,7 @@ if ($showHardwareConfig) {
             print STDERR "writing $fn...\n";
             mkpath($outDir, 0, 0755);
             write_file($fn, <<EOF);
-            @flake@
+@flake@
 EOF
         } else {
             print STDERR "warning: not overwriting existing $fn\n";
