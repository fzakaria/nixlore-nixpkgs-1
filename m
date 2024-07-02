From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-play-none: init at 0-unstable-2022-12-15
Date: Tue, 02 Jul 2024 14:23:59 +0000
Message-ID: <314116.rc1662633443@nixpkgs.nixlore.dev>
In-Reply-To: <314116.rc1661603853@nixpkgs.nixlore.dev>
References: <314116@nixpkgs.nixlore.dev> <314116.rc1661603853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314116#discussion_r1662633443
X-GitHub-Login: MatthewCroughan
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

I don't agree. I took this directly from https://github.com/NixOS/nixpkgs/blob/29fe096e2030dd8741bb97dc1c06547816ac957f/pkgs/by-name/pr/proton-ge-bin/package.nix#L46-L50
