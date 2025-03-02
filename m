From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdom: add sourceProvenance to metadata
Date: Sun, 02 Mar 2025 01:42:10 +0000
Message-ID: <386276.patch.b33050cf0de0@nixpkgs.nixlore.dev>
In-Reply-To: <386276@nixpkgs.nixlore.dev>
References: <386276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386276/commits/b33050cf0de0f2af6de825ee04937415cd245ff9
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jd/jdom/package.nix b/pkgs/by-name/jd/jdom/package.nix
index 6e5003b4105a..10fe91ba4f0b 100644
--- a/pkgs/by-name/jd/jdom/package.nix
+++ b/pkgs/by-name/jd/jdom/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     description = "Java-based solution for accessing, manipulating, and outputting XML data from Java code";
     homepage = "http://www.jdom.org";
     platforms = platforms.unix;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.bsdOriginal;
   };
 }
