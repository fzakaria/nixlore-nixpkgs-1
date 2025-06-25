From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavebox: mark as vulnerable
Date: Wed, 25 Jun 2025 15:02:51 +0000
Message-ID: <419912.patch.c01a1f2d3b68@nixpkgs.nixlore.dev>
In-Reply-To: <419912@nixpkgs.nixlore.dev>
References: <419912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419912/commits/c01a1f2d3b68e1905cc5fe1eddc9e7a1679ea252
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wavebox/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/wavebox/package.nix b/pkgs/by-name/wa/wavebox/package.nix
index 22f49638e404..41c1daa3b4a3 100644
--- a/pkgs/by-name/wa/wavebox/package.nix
+++ b/pkgs/by-name/wa/wavebox/package.nix
@@ -236,6 +236,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    knownVulnerabilities = [
+      "wavebox has been removed in NixOS unstable. It's an unmaintained security relevant package"
+    ];
     description = "Wavebox Productivity Browser";
     homepage = "https://wavebox.io";
     license = lib.licenses.unfree;
