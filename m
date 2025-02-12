From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Format: lib/fileset/internal.nix
Date: Wed, 12 Feb 2025 07:43:21 +0000
Message-ID: <381381.patch.e0fe216f4912@nixpkgs.nixlore.dev>
In-Reply-To: <381381@nixpkgs.nixlore.dev>
References: <381381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381381/commits/e0fe216f4912dd88a021d12a44155fd2cfeb31c8
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/internal.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 1fd0a7e2350d..4674a321b3ae 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -276,7 +276,6 @@ rec {
 
     Note that this function is strict, it evaluates the entire tree
 
-
     # Inputs
 
     `path`
@@ -322,7 +321,6 @@ rec {
 
     Note that this function is partially lazy.
 
-
     # Inputs
 
     `path`
