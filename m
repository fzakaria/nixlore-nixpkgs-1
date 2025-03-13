From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_sublime4-dev:_4191_=E2=86=92_4196?=
Date: Thu, 13 Mar 2025 12:53:11 +0000
Message-ID: <389500.patch.d7af1e980af4@nixpkgs.nixlore.dev>
In-Reply-To: <389500@nixpkgs.nixlore.dev>
References: <389500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389500/commits/d7af1e980af453b51746ed63bcf3504bbd890b12
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python 3.3 plug-in host still depends on openssl 1.1 but a `disable_plugin_host_3.3` settings key was introduced, allowing user to force the extension packages to use Python 3.8 host, which does not depend on insecure variant.
---
 pkgs/applications/editors/sublime/4/packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/packages.nix b/pkgs/applications/editors/sublime/4/packages.nix
index b4f8852f31e5..b125ad8c2896 100644
--- a/pkgs/applications/editors/sublime/4/packages.nix
+++ b/pkgs/applications/editors/sublime/4/packages.nix
@@ -11,9 +11,9 @@ in
   } { };
 
   sublime4-dev = common {
-    buildVersion = "4191";
+    buildVersion = "4196";
     dev = true;
-    x64sha256 = "fJy0BNToM8beMv5jYdFiecyjudzTG+r0mEpi9erZs4A=";
-    aarch64sha256 = "KgqZ9+rEGM9wcgqk+CenFInmDc3jPMdnRBpTREHBpjE=";
+    x64sha256 = "lsvPDqN9YkhDl/4LjLoHkV+Po9lTJpS498awzMMCh3c=";
+    aarch64sha256 = "Bwy69jCKkj8AT8WeMXJ3C+yUk+PArHETyp1ZvMXjR5A=";
   } { };
 }
