From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distribution: 3.0.0-beta.1 -> 3.0.0-rc.1
Date: Fri, 08 Nov 2024 19:02:51 +0000
Message-ID: <354430.rc1834914467@nixpkgs.nixlore.dev>
In-Reply-To: <354430.patch.910a10db55e9@nixpkgs.nixlore.dev>
References: <354430@nixpkgs.nixlore.dev> <354430.patch.910a10db55e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354430#discussion_r1834914467
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
> @@ -45,7 +45,7 @@ buildGoModule rec {
>      homepage = "https://distribution.github.io/distribution/";
>      changelog = "https://github.com/distribution/distribution/releases/tag/v${version}";
>      license = licenses.asl20;
> -    maintainers = [ ];
> +    maintainers = [ katexochen ];

error: undefined variable 'katexochen'
