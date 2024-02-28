From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Wed, 28 Feb 2024 13:17:35 +0000
Message-ID: <287908.rc1505951228@nixpkgs.nixlore.dev>
In-Reply-To: <287908.rc1501685585@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.rc1501685585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1505951228
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    echo "Cleaning up fusemount"
> +    fusermount -qzu "$_config_dir/opt"
> +  }
> +
> +trap fusecleanup 1 2 3 6 15
> +
> +  fusecleanup
> +  mkdir -p "$_config_dir/opt" "$_config_dir/optdiff"

Who is "they" in this instance? Did you retrieve the contents of this wrapper script from somewhere else? I ask, because it seems quite complex for a node application.
