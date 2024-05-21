From: "Jon" <16549839+gnuion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update pkgs/by-name/ch/chart-releaser/package.nix
Date: Tue, 21 May 2024 11:51:13 +0000
Message-ID: <313376.patch.cb8f1fad7e14@nixpkgs.nixlore.dev>
In-Reply-To: <313376@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376/commits/cb8f1fad7e142ddcb4ab1cb3b1c099747641d9dd
X-GitHub-Login: gnuion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dawid Dziurla <dawidd0811@gmail.com>
---
 pkgs/by-name/ch/chart-releaser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
index 4bacdccc5e03..915ae131a667 100644
--- a/pkgs/by-name/ch/chart-releaser/package.nix
+++ b/pkgs/by-name/ch/chart-releaser/package.nix
@@ -35,9 +35,9 @@ buildGoModule rec {
   ldflags = [
     "-w"
     "-s"
-    "-X github.com/helm/chart-releaser/v3/ct/cmd.Version=${version}"
-    "-X github.com/helm/chart-releaser/v3/ct/cmd.GitCommit=${src.rev}"
-    "-X github.com/helm/chart-releaser/v3/ct/cmd.BuildDate=19700101-00:00:00"
+    "-X github.com/helm/chart-releaser/cr/cmd.Version=${version}"
+    "-X github.com/helm/chart-releaser/cr/cmd.GitCommit=${src.rev}"
+    "-X github.com/helm/chart-releaser/cr/cmd.BuildDate=19700101-00:00:00"
   ];
 
   nativeBuildInputs = [ installShellFiles makeWrapper ];
