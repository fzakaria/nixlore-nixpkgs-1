From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-review: 0.4.0 -> 0.5.0
Date: Fri, 25 Apr 2025 12:21:01 +0000
Message-ID: <401733.patch.a7267f91f6fa@nixpkgs.nixlore.dev>
In-Reply-To: <401733@nixpkgs.nixlore.dev>
References: <401733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401733/commits/a7267f91f6faac61611b20b5028218d970edbb1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-review/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kube-review/package.nix b/pkgs/by-name/ku/kube-review/package.nix
index d79fe86c261f..ac50c2f26999 100644
--- a/pkgs/by-name/ku/kube-review/package.nix
+++ b/pkgs/by-name/ku/kube-review/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "kube-review";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "anderseknert";
     repo = "kube-review";
     tag = "v${version}";
-    hash = "sha256-0wDapaV1e6QNZWeHG86t12iu1yW1LW6mnpdWIrwvBFk=";
+    hash = "sha256-W+JF8MR+x6vova6hRw0omXXhT40qXmdZciAdt2bi6jM=";
   };
 
-  vendorHash = "sha256-lzhjIX+67S+68erlJNHVXMKgRFUUyG+ymZEKVKRRpRc=";
+  vendorHash = "sha256-xHiHeSoiT/5h8pHTBTq1g/zJtnCbcUs+qMJ4vHjWzog=";
   ldflags = [
     "-X github.com/anderseknert/kube-review/cmd.version=v${version}"
   ];
