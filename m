From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 03 Mar 2025 18:44:31 +0000
Message-ID: <384857.rc1978005357@nixpkgs.nixlore.dev>
In-Reply-To: <384857.rc1977938369@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.rc1977938369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1978005357
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +      (
> +        cd dir
> +        ${lib.getExe nixfmt-tree}
> +      )
> +
> +      if [[ "$(<a.nix)" != "$(<../formatted.nix)" ]]; then
> +        echo "File default.nix was not formatted properly after running treefmt without arguments in dir"

Fixed, thanks!
