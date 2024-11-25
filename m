From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] topiary: add maintainer nartsiss
Date: Mon, 25 Nov 2024 22:43:38 +0000
Message-ID: <359145.patch.93a799bab4a7@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145/commits/93a799bab4a7880e91df1e383d08f8c2795fc41b
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topiary/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/topiary/package.nix b/pkgs/by-name/to/topiary/package.nix
index 7ff9bca4238e..ed89a05309dd 100644
--- a/pkgs/by-name/to/topiary/package.nix
+++ b/pkgs/by-name/to/topiary/package.nix
@@ -73,6 +73,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/tweag/topiary";
     changelog = "https://github.com/tweag/topiary/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ figsoda ];
+    maintainers = with lib.maintainers; [
+      figsoda
+      nartsiss
+    ];
   };
 }
