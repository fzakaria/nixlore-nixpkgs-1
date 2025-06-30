From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pakku: init at 1.2.1
Date: Mon, 30 Jun 2025 04:41:46 +0000
Message-ID: <421153.rc2174208587@nixpkgs.nixlore.dev>
In-Reply-To: <421153.rc2174175297@nixpkgs.nixlore.dev>
References: <421153@nixpkgs.nixlore.dev> <421153.rc2174175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421153#discussion_r2174208587
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion --cmd pakku \
> +      --bash <($out/bin/pakku --generate-completion=bash) \
> +      --fish <($out/bin/pakku --generate-completion=fish) \
> +      --zsh <($out/bin/pakku --generate-completion=zsh)
> +  '';

Suggesting emulator is now deprecated, folks are working on a better alternative: #406310
