From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gssg: fix typo of ldflags
Date: Sat, 12 Dec 2026 02:13:29 +0000
Message-ID: <601131.patch.639f8914ad63@nixpkgs.nixlore.dev>
In-Reply-To: <601131@nixpkgs.nixlore.dev>
References: <601131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601131/commits/639f8914ad63f5302ced8c2f5b741adb724adc46
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gssg/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/gs/gssg/package.nix b/pkgs/by-name/gs/gssg/package.nix
index ad71b49f0737..ba86c9b41178 100644
--- a/pkgs/by-name/gs/gssg/package.nix
+++ b/pkgs/by-name/gs/gssg/package.nix
@@ -18,10 +18,7 @@ buildGoModule {
 
   vendorHash = "sha256-NxfZbwKo8SY0XfWivQ42cNqIbJQ1EBsxPFr70ZU9G6E=";
 
-  ldFlags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   passthru = {
     updateScript = unstableGitUpdater { };
