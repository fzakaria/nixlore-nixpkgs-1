From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.7.6 -> 2.8.4
Date: Mon, 03 Jun 2024 04:10:56 +0000
Message-ID: <316076.rc1623762206@nixpkgs.nixlore.dev>
In-Reply-To: <316076.rc1623645510@nixpkgs.nixlore.dev>
References: <316076@nixpkgs.nixlore.dev> <316076.rc1623645510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316076#discussion_r1623762206
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -57,7 +57,7 @@ buildGoModule {
>        --fish <($out/bin/caddy completion fish) \
>        --zsh <($out/bin/caddy completion zsh)
>    '';
> -
> +  tags = [ "nobadger" ];

Done, thank you!
