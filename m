From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pkgs/by-name: Fix some unstableGitUpdater users
Date: Sun, 05 May 2024 14:15:44 +0000
Message-ID: <309129.rc1590324232@nixpkgs.nixlore.dev>
In-Reply-To: <309129.rc1590234382@nixpkgs.nixlore.dev>
References: <309129@nixpkgs.nixlore.dev> <309129.rc1590234382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309129#discussion_r1590324232
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
> @@ -160,7 +160,10 @@ stdenv.mkDerivation {
>      )
>    '';
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = unstableGitUpdater {
> +    # Tags inherited from Darktable, + a "nightly" 0.0.0 tag that new artefacts get attached to

this project has historically leaned BrE, and anyway it's not a typo
