From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neonmodem: init at 1.0.6
Date: Sat, 08 Mar 2025 13:43:11 +0000
Message-ID: <388207.rc1986083938@nixpkgs.nixlore.dev>
In-Reply-To: <388207.patch.e7b4e6e14dbe@nixpkgs.nixlore.dev>
References: <388207@nixpkgs.nixlore.dev> <388207.patch.e7b4e6e14dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388207#discussion_r1986083938
X-GitHub-Login: ethancedwards8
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

add versionCheckHook if possible
