From: "Ninjackson" <84806918+NinjacksonXV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove trailing whitespace
Date: Sun, 15 Jun 2025 21:35:29 +0000
Message-ID: <417067.patch.13fc7e4d50ed@nixpkgs.nixlore.dev>
In-Reply-To: <417067@nixpkgs.nixlore.dev>
References: <417067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417067/commits/13fc7e4d50edf142116f70e53661c14fda8ab6aa
X-GitHub-Login: ninjack-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 92e2ba9d8b09..d3d3225813ce 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -335,7 +335,7 @@ rec {
             installShellCompletion --cmd docker \
               --bash <($out/bin/docker completion bash) \
               --fish <($out/bin/docker completion fish) \
-              --zsh <($out/bin/docker completion zsh) 
+              --zsh <($out/bin/docker completion zsh)
           '';
 
         passthru = {
