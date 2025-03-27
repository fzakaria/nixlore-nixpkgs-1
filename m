From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 1.3.9 -> 1.3.14; moonlight: improved stuff and fixed updating
Date: Thu, 27 Mar 2025 17:45:11 +0000
Message-ID: <389945.rc2017288770@nixpkgs.nixlore.dev>
In-Reply-To: <389945.patch.3d6298f1db79@nixpkgs.nixlore.dev>
References: <389945@nixpkgs.nixlore.dev> <389945.patch.3d6298f1db79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389945#discussion_r2017288770
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

What do you consider broken with the `updateScript`? It works as it is on master for me.
