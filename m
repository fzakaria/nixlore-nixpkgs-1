From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-play-none: init at 0-unstable-2022-12-15
Date: Tue, 02 Jul 2024 14:29:39 +0000
Message-ID: <314116.rc1662644627@nixpkgs.nixlore.dev>
In-Reply-To: <314116.rc1661603853@nixpkgs.nixlore.dev>
References: <314116@nixpkgs.nixlore.dev> <314116.rc1661603853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314116#discussion_r1662644627
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-play-none/package.nix b/pkgs/by-name/st/steam-play-none/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    install -Dt $steamcompattool -m755 launch.sh
> +
> +    runHook postInstall
> +
> +  '';
> +
> +  meta = {
> +    description = ''

According to [meta.chapter.md](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#description-var-meta-description), `description` should be one-line.

I guess I'll leave it as is and if anyone wants to fix that, create a PR that targets both packages.
