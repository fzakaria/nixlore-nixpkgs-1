From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dioxionary: init at 1.1.4
Date: Sun, 16 Mar 2025 01:49:42 +0000
Message-ID: <390260.rc1997458122@nixpkgs.nixlore.dev>
In-Reply-To: <390260.rc1997456845@nixpkgs.nixlore.dev>
References: <390260@nixpkgs.nixlore.dev> <390260.rc1997456845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390260#discussion_r1997458122
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxionary/package.nix b/pkgs/by-name/di/dioxionary/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  postInstall = ''
> +    installShellCompletion --cmd dioxionary \
> +      --bash <($out/bin/dioxionary completion bash) \
> +      --zsh <($out/bin/dioxionary completion zsh) \
> +      --fish <($out/bin/dioxionary completion fish)
> +  '';
> +
> +  doCheck = false;

Please do.
