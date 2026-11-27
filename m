From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fixup! various: Improve meta.position accuracy
Date: Fri, 27 Nov 2026 11:48:08 +0000
Message-ID: <594068.patch.5d8ec42a981d@nixpkgs.nixlore.dev>
In-Reply-To: <594068@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068/commits/5d8ec42a981d728dccf52a36a1b8d12c2bc771e3
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index daccc319f2b2..ce75f47e3fe4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4547,7 +4547,7 @@ with pkgs;
           };
         }).overrideAttrs
           (old: {
-            meta = old.meta or {} // ccache.meta;
+            meta = old.meta or { } // ccache.meta;
           })
       )
       {
