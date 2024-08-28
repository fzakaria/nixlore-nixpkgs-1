From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] julia_110-bin: 1.10.4 -> 1.10.5
Date: Wed, 28 Aug 2024 18:41:34 +0000
Message-ID: <337997.patch.1f3e86eccb59@nixpkgs.nixlore.dev>
In-Reply-To: <337997@nixpkgs.nixlore.dev>
References: <337997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337997/commits/1f3e86eccb59e972309c2d748236381f23206da2
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 1bd63129639e..5e88c4fe1ca0 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -30,12 +30,12 @@ in
     { });
   julia_110-bin = wrapJulia (callPackage
     (import ./generic-bin.nix {
-      version = "1.10.4";
+      version = "1.10.5";
       sha256 = {
-        x86_64-linux = "079f61757c3b5b40d2ade052b3cc4816f50f7ef6df668825772562b3746adff1";
-        aarch64-linux = "ae4ae6ade84a103cdf30ce91c8d4035a0ef51c3e2e66f90a0c13abeb4e100fc4";
-        x86_64-darwin = "259c18a5294dd41cc60117ecb9fc5a8b2f659807284903a65439fb9d3818c763";
-        aarch64-darwin = "97b88d7f9b5724118769f3a3bd259f8f7ada48cdecf3d584cf68162dd873dd10";
+        x86_64-linux = "33497b93cf9dd65e8431024fd1db19cbfbe30bd796775a59d53e2df9a8de6dc0";
+        aarch64-linux = "59620a93cd64542d1f901ef9cfaecd310d0673b2bab2e2345774d456952a7ad0";
+        x86_64-darwin = "fb2754d6038c54abc8c04aff6dfe5b51987a6834d4a7a4658130f59e36d9b403";
+        aarch64-darwin = "d503d720169e58dd60244063831a6f7bc72a345529a9622f6dc9f3825b0b9ab6";
       };
     })
     { });
