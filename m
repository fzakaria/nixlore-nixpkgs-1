From: "Jeremy Baxter" <jtbx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dtools: 2.106.0 -> 2.106.1
Date: Mon, 08 Jan 2024 04:10:31 +0000
Message-ID: <279497.patch.c55edb1cfb8c@nixpkgs.nixlore.dev>
In-Reply-To: <279497@nixpkgs.nixlore.dev>
References: <279497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279497/commits/c55edb1cfb8ce43b4de73cd19bcb76ab7ff887c8
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dtools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/dtools/default.nix b/pkgs/development/tools/dtools/default.nix
index 5b525f3067f2..de4038fd346d 100644
--- a/pkgs/development/tools/dtools/default.nix
+++ b/pkgs/development/tools/dtools/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "dtools";
-  version = "2.106.0";
+  version = "2.106.1";
 
   src = fetchFromGitHub {
     owner = "dlang";
