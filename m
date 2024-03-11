From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fix upsnap
Date: Mon, 11 Mar 2024 17:46:32 +0000
Message-ID: <295071.patch.aa9db9de79fb@nixpkgs.nixlore.dev>
In-Reply-To: <295071@nixpkgs.nixlore.dev>
References: <295071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295071/commits/aa9db9de79fb69002d5a772e8f707c0d1ae3a079
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsnap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/up/upsnap/package.nix b/pkgs/by-name/up/upsnap/package.nix
index 35bd12edcfc5..b5de70529a11 100644
--- a/pkgs/by-name/up/upsnap/package.nix
+++ b/pkgs/by-name/up/upsnap/package.nix
@@ -21,6 +21,8 @@ in
     inherit src;
     sourceRoot = "${src.name}/backend";
 
+    # outputs = ["out"];
+
     preBuild = let
       frontend = mkPnpmPackage {
         inherit src;
