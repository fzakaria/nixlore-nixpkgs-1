From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Full treewide Nix format and enforcement [skip treewide]
Date: Thu, 13 Mar 2025 15:19:14 +0000
Message-ID: <380990.rc1993762272@nixpkgs.nixlore.dev>
In-Reply-To: <380990.patch.398e74f70b6e@nixpkgs.nixlore.dev>
References: <380990@nixpkgs.nixlore.dev> <380990.patch.398e74f70b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380990#discussion_r1993762272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -28,10 +28,10 @@ let
> [...]
>  // pkgs.mkShellNoCC {
> +  inputsFrom = [
> +    fmt.shell
> +  ];
>    packages = with pkgs; [
> -    # The default formatter for Nix code
> -    # See https://github.com/NixOS/nixfmt
> -    nixfmt-rfc-style

Can we keep this here so that people can just keep running nixmft?
