From: "darwincereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Fixed error
Date: Sun, 22 Dec 2024 00:44:40 +0000
Message-ID: <367252.patch.fcbb1f34074c@nixpkgs.nixlore.dev>
In-Reply-To: <367252@nixpkgs.nixlore.dev>
References: <367252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367252/commits/fcbb1f34074c1af7f60fb108712d5a71de4eef5f
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahoy/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
index 58dced2d903d..a3e59b1da26d 100644
--- a/pkgs/by-name/ah/ahoy/package.nix
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -17,8 +17,6 @@ buildGoModule rec {
   ldflags = [
     "-s -w -X main.version=${version} -X main.GitCommit= -X main.GitBranch= -X main.BuildTime="
   ];
-  nativeBuildInputs = [ go ];
-  buildInputs = [ imagemagick ];
   meta = {
     description = "Create self-documenting cli programs from YAML files. Easily wrap bash, grunt, npm, docker, (anything) to standardize your processes and make the lives of the people working on your project better.";
     homepage = "https://github.com/ahoy-cli/ahoy";
