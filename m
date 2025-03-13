From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Full treewide Nix format and enforcement [skip treewide]
Date: Thu, 13 Mar 2025 20:20:16 +0000
Message-ID: <380990.rc1994250957@nixpkgs.nixlore.dev>
In-Reply-To: <380990.rc1993762272@nixpkgs.nixlore.dev>
References: <380990@nixpkgs.nixlore.dev> <380990.rc1993762272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380990#discussion_r1994250957
X-GitHub-Login: infinisil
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

They can, the treefmt wrapper includes nixfmt :)
