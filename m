From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cudaPackages.saxpy: re-enable eval for Jetsons
Date: Thu, 21 Mar 2024 00:44:53 +0000
Message-ID: <297590.patch.2906f88afd53@nixpkgs.nixlore.dev>
In-Reply-To: <297590@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590/commits/2906f88afd53be2b34f7c892885839a76580be3e
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/saxpy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/saxpy/default.nix b/pkgs/development/cuda-modules/saxpy/default.nix
index bc299dea006f..d50565e432a4 100644
--- a/pkgs/development/cuda-modules/saxpy/default.nix
+++ b/pkgs/development/cuda-modules/saxpy/default.nix
@@ -56,6 +56,5 @@ backendStdenv.mkDerivation {
     license = lib.licenses.mit;
     maintainers = lib.teams.cuda.members;
     platforms = lib.platforms.unix;
-    badPlatforms = lib.optionals flags.isJetsonBuild platforms;
   };
 }
