From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 21 May 2025 18:24:42 +0000
Message-ID: <377334.rc2100915792@nixpkgs.nixlore.dev>
In-Reply-To: <377334.rc2100637833@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev> <377334.rc2100637833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#discussion_r2100915792
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -87,6 +96,12 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];

+1, just -v works
