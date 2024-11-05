From: "Mathieu St-Louis" <matfino+gh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] testkube: do not skip check phase
Date: Tue, 05 Nov 2024 03:21:04 +0000
Message-ID: <353751.patch.feb8a2753c1f@nixpkgs.nixlore.dev>
In-Reply-To: <353751@nixpkgs.nixlore.dev>
References: <353751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353751/commits/feb8a2753c1f2c9fd5a35edc9b4fd26c293ac1e4
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testkube/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
index 6f2a5345d2f8..d7873de11233 100644
--- a/pkgs/by-name/te/testkube/package.nix
+++ b/pkgs/by-name/te/testkube/package.nix
@@ -23,7 +23,6 @@ buildGoModule rec {
     "-X main.date=1970-01-01-00:00:01"
   ];
 
-  doCheck = false;
   subPackages = [ "cmd/kubectl-testkube" ];
 
   meta = {
