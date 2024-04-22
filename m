From: "Julien Goux" <hi@jgoux.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] infisical: set infisical team members as the maintainers
Date: Mon, 22 Apr 2024 07:05:56 +0000
Message-ID: <305931.patch.4e869f07b2f4@nixpkgs.nixlore.dev>
In-Reply-To: <305931@nixpkgs.nixlore.dev>
References: <305931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305931/commits/4e869f07b2f4cb5bc8bffd2745b845438b44965e
X-GitHub-Login: jgoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/infisical/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/infisical/default.nix b/pkgs/development/tools/infisical/default.nix
index cf7efdca7849..be008a8d8cb5 100644
--- a/pkgs/development/tools/infisical/default.nix
+++ b/pkgs/development/tools/infisical/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
     changelog = "https://github.com/infisical/infisical/releases/tag/infisical-cli%2Fv${version}";
     license = licenses.mit;
     mainProgram = "infisical";
-    maintainers = [ maintainers.ivanmoreau ];
+    maintainers = teams.infisical.members;
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
