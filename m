From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 1.14.9 -> 1.14.10
Date: Wed, 19 Feb 2025 15:20:51 +0000
Message-ID: <383407.patch.b601637a74c8@nixpkgs.nixlore.dev>
In-Reply-To: <383407@nixpkgs.nixlore.dev>
References: <383407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383407/commits/b601637a74c84eb4ffa6f5495da4dbba7982cd93
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index a418ac534d51..351a2e6af053 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -39,13 +39,13 @@
 
 let
   pname = "pcloud";
-  version = "1.14.9";
-  code = "XZjcLF5ZnbPpMxAlI5FuU39vntbjAhMhVEVV";
+  version = "1.14.10";
+  code = "XZLHKH5Z2KieO7jdb34LVHFY8okPD8bpqXM7";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-9YgXF2oAbIN8k33wveCPnc4fU3mYv1RB2/jeHmbockY=";
+    hash = "sha256-yIsUScXGmIoZc1Mawq/SVrpJWMYFn1G/ovukLWMYVa8=";
   };
 
   appimageContents = appimageTools.extractType2 {
