From: "Hacky-The-Sheep" <jon.nguyen7@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixed typo on man page
Date: Wed, 13 Mar 2024 04:36:55 +0000
Message-ID: <295515.patch.1e6f3ea22fd1@nixpkgs.nixlore.dev>
In-Reply-To: <295515@nixpkgs.nixlore.dev>
References: <295515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295515/commits/1e6f3ea22fd1df5286026ce7cf4e4e8e7f1824a6
X-GitHub-Login: Hacky-The-Sheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gonamer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gonamer/default.nix b/pkgs/by-name/go/gonamer/default.nix
index 3fa6744478f4..bfb24bf53e73 100644
--- a/pkgs/by-name/go/gonamer/default.nix
+++ b/pkgs/by-name/go/gonamer/default.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
   ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
 
   postInstall = ''
-    $out/bin/gonamer man > pop.1
+    $out/bin/gonamer man > gonamer.1
     installManPage gonamer.1
     installShellCompletion --cmd gonamer \
       --bash <($out/bin/gonamer completion bash) \
