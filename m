From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neonmodem: init at 1.0.6
Date: Sat, 08 Mar 2025 17:16:53 +0000
Message-ID: <388207.rc1986119483@nixpkgs.nixlore.dev>
In-Reply-To: <388207.rc1986083938@nixpkgs.nixlore.dev>
References: <388207@nixpkgs.nixlore.dev> <388207.rc1986083938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388207#discussion_r1986119483
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neonmodem/package.nix b/pkgs/by-name/ne/neonmodem/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    export XDG_CACHE_HOME="$(mktemp -d)"
> +
> +    installShellCompletion --cmd neonmodem \
> +      --bash <($out/bin/neonmodem completion bash) \
> +      --fish <($out/bin/neonmodem completion fish) \
> +      --zsh <($out/bin/neonmodem completion zsh)
> +  '';
> +

No option that prints the version, sadly
