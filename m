From: "Jon" <16549839+gnuion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/by-name/ch/chart-releaser/package.nix
Date: Tue, 21 May 2024 11:51:11 +0000
Message-ID: <313376.patch.c8e61a10a663@nixpkgs.nixlore.dev>
In-Reply-To: <313376@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376/commits/c8e61a10a663e1fec8c950e1668c36ab09b14654
X-GitHub-Login: gnuion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dawid Dziurla <dawidd0811@gmail.com>
---
 pkgs/by-name/ch/chart-releaser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
index f76ba1922e40..7d6e2b7ed552 100644
--- a/pkgs/by-name/ch/chart-releaser/package.nix
+++ b/pkgs/by-name/ch/chart-releaser/package.nix
@@ -45,9 +45,9 @@ buildGoModule rec {
 
   postInstall = ''
     installShellCompletion --cmd cr \
-      --bash <($out/bin/ct completion bash) \
-      --zsh <($out/bin/ct completion zsh) \
-      --fish <($out/bin/ct completion fish) \
+      --bash <($out/bin/cr completion bash) \
+      --zsh <($out/bin/cr completion zsh) \
+      --fish <($out/bin/cr completion fish) \
 
     wrapProgram $out/bin/cr --prefix PATH : ${lib.makeBinPath [
       coreutils
