From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hr: 1.4 -> 1.5
Date: Sat, 08 Mar 2025 19:24:08 +0000
Message-ID: <388274.patch.9ff6137d4723@nixpkgs.nixlore.dev>
In-Reply-To: <388274@nixpkgs.nixlore.dev>
References: <388274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388274/commits/9ff6137d4723a1640a587ab6144d2827dadbf4a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hr/hr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hr/hr/package.nix b/pkgs/by-name/hr/hr/package.nix
index b5f52e9a6a57..3a995fc06115 100644
--- a/pkgs/by-name/hr/hr/package.nix
+++ b/pkgs/by-name/hr/hr/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hr";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "LuRsT";
     repo = "hr";
     rev = version;
-    sha256 = "sha256-Pcnkiq7ipLoz6MFWZkCIxneUuZ3w/d+iqiyTz55WZvs=";
+    sha256 = "sha256-05num4v8C3n+uieKQJVLOzu9OOMBsUMPqq08Ou6gmYQ=";
   };
 
   dontBuild = true;
