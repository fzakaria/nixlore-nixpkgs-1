From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.fileset.difference: fix type docs
Date: Mon, 26 May 2025 20:06:45 +0000
Message-ID: <411227.patch.94817274d220@nixpkgs.nixlore.dev>
In-Reply-To: <411227@nixpkgs.nixlore.dev>
References: <411227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411227/commits/94817274d2208ef5356b2dc450c22fdf195f8501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
index acb7ac10c237..17393a81860f 100644
--- a/lib/fileset/default.nix
+++ b/lib/fileset/default.nix
@@ -703,7 +703,7 @@ in
     # Type
 
     ```
-    union :: FileSet -> FileSet -> FileSet
+    difference :: FileSet -> FileSet -> FileSet
     ```
 
     # Examples
