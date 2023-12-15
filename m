From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ungoogled-chromium: 120.0.6099.71-1 -> 120.0.6099.109-1
Date: Fri, 15 Dec 2023 15:31:17 +0000
Message-ID: <274486.patch.e2da9f5b7a3d@nixpkgs.nixlore.dev>
In-Reply-To: <274486@nixpkgs.nixlore.dev>
References: <274486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274486/commits/e2da9f5b7a3dd939e5e06865e7ef666f7410bd5b
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2023/12/stable-channel-update-for-desktop_12.html

This update includes 9 security fixes.

CVEs:
CVE-2023-6702 CVE-2023-6703 CVE-2023-6704 CVE-2023-6705 CVE-2023-6706
CVE-2023-6707

(cherry picked from commit 3644340b6e470140386de27e5789354e0ea0fbf1)
---
 .../networking/browsers/chromium/upstream-info.nix     | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.nix b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
index 8f8d1711f05c..f3aead57f70a 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.nix
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
@@ -54,12 +54,12 @@
         version = "2023-10-23";
       };
       ungoogled-patches = {
-        rev = "120.0.6099.71-1";
-        sha256 = "1wl8ykvpcww399xi8p3i8bp78fq44hpcnvijlg42ikxmrpsashjb";
+        rev = "120.0.6099.109-1";
+        sha256 = "1hdl0yfmarr1sjj9zkrw095rjs5qb0ldz17b8hir2gnmw71va9f2";
       };
     };
-    sha256 = "0jpmrp6cgm8xbsdrl219h5hr7yi0dan2qrhbwrkx3xxn2wi1v1nq";
-    sha256bin64 = "15r1kx4jnbrcw7kfma528ks5ic17s4ydh1ncsb680himhln02z64";
-    version = "120.0.6099.71";
+    sha256 = "08rrkjd4xn8l8hbfc7jawjda85za9856i0fsimj9bg4zyg33rfk5";
+    sha256bin64 = "0arwmfj9wnwray0gq0mmlcnq4azka1mg0kni3qb5fqsz3x04kha9";
+    version = "120.0.6099.109";
   };
 }
