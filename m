From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] ktfmt: fix meta.license
Date: Tue, 28 Nov 2023 15:57:32 +0000
Message-ID: <270679.patch.0a957d97ccbb@nixpkgs.nixlore.dev>
In-Reply-To: <270679@nixpkgs.nixlore.dev>
References: <270679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270679/commits/0a957d97ccbb758f9cb8eb6afd46b9b337d12bc5
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktfmt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kt/ktfmt/package.nix b/pkgs/by-name/kt/ktfmt/package.nix
index 8417d6a0d0d6..ec7fb2f41862 100644
--- a/pkgs/by-name/kt/ktfmt/package.nix
+++ b/pkgs/by-name/kt/ktfmt/package.nix
@@ -30,7 +30,7 @@ maven.buildMavenPackage rec {
   meta = with lib; {
     description = "A program that reformats Kotlin source code to comply with the common community standard for Kotlin code conventions.";
     homepage = "https://github.com/facebook/ktfmt";
-    license = licenses.apsl20;
+    license = licenses.asl20;
     mainProgram = "ktfmt";
     maintainers = with maintainers; [ ghostbuster91 ];
     inherit (jre_headless.meta) platforms;
