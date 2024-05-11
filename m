From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 15:18:01 +0000
Message-ID: <310343.rc1597463773@nixpkgs.nixlore.dev>
In-Reply-To: <310343.rc1597451524@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.rc1597451524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597463773
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/0002-Load-nix-extensions.patch b/pkgs/tools/security/ghidra/0002-Load-nix-extensions.patch
> @@ -0,0 +1,16 @@
> [...]
> +index ea12a661f..2bf198ff3 100644
> +--- a/Ghidra/Framework/Utility/src/main/java/utility/application/ApplicationUtilities.java
> ++++ b/Ghidra/Framework/Utility/src/main/java/utility/application/ApplicationUtilities.java
> +@@ -55,6 +55,11 @@ public class ApplicationUtilities {
> + 	 * @return The primary application root directory, or null if it could not be found.
> + 	 */
> + 	private static ResourceFile findPrimaryApplicationRootDir() {
> ++		String nixGhidraHome = System.getenv("NIX_GHIDRAHOME");

Done!
