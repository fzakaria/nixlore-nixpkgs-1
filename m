From: "Matt Traudt" <sirmatt@ksu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] grab-site: re-add ivan as maintainer
Date: Fri, 21 Jun 2024 21:33:00 +0000
Message-ID: <321601.patch.7ccdab6b086f@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601/commits/7ccdab6b086f3b938676efeb0a7385ab86857ec2
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grab-site/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/grab-site/package.nix b/pkgs/by-name/gr/grab-site/package.nix
index 273f7e22a381..a34d440de3f2 100644
--- a/pkgs/by-name/gr/grab-site/package.nix
+++ b/pkgs/by-name/gr/grab-site/package.nix
@@ -41,6 +41,7 @@ buildPythonApplication rec {
   meta = with lib; {
     description = "Crawler for web archiving with WARC output";
     homepage = "https://github.com/ArchiveTeam/grab-site";
+    maintainers = with maintainers; [ ivan ];
     license = licenses.mit;
   };
 }
