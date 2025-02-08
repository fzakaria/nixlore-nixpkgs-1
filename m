From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] librenms: switch to tag
Date: Sat, 08 Feb 2025 12:05:05 +0000
Message-ID: <380332.patch.cb4d0ab07ec9@nixpkgs.nixlore.dev>
In-Reply-To: <380332@nixpkgs.nixlore.dev>
References: <380332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380332/commits/cb4d0ab07ec97faa2feee76123a37e32e2ac8a0e
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librenms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index 596d40d1705c..608cde4c8ab5 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -32,7 +32,7 @@ phpPackage.buildComposerProject2 rec {
   src = fetchFromGitHub {
     owner = "librenms";
     repo = pname;
-    rev = "${version}";
+    tag = version;
     sha256 = "sha256-Uo+JOgb1KSZkludoupIIGnuK88ER3LthGnGmShpkrNU=";
   };
 
