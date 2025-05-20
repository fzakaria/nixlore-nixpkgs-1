From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfpx: mark as vulnerable
Date: Tue, 20 May 2025 13:12:15 +0000
Message-ID: <409064.patch.f77ec621b8b7@nixpkgs.nixlore.dev>
In-Reply-To: <409064@nixpkgs.nixlore.dev>
References: <409064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409064/commits/f77ec621b8b73f44b80998693108eb7672dfb0ff
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfpx/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libfpx/package.nix b/pkgs/by-name/li/libfpx/package.nix
index 08851aa47759..714a3b58a2a0 100644
--- a/pkgs/by-name/li/libfpx/package.nix
+++ b/pkgs/by-name/li/libfpx/package.nix
@@ -43,5 +43,10 @@ stdenv.mkDerivation rec {
     description = "Library for manipulating FlashPIX images";
     license = "Flashpix";
     platforms = platforms.all;
+    knownVulnerabilities = [
+      "CVE-2017-12921"
+      "CVE-2017-12925"
+      "CVE-2017-12920"
+    ];
   };
 }
