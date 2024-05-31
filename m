From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.7.6 -> 2.8.4
Date: Fri, 31 May 2024 18:55:10 +0000
Message-ID: <316076.rc1622839816@nixpkgs.nixlore.dev>
In-Reply-To: <316076.rc1622809766@nixpkgs.nixlore.dev>
References: <316076@nixpkgs.nixlore.dev> <316076.rc1622809766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316076#discussion_r1622839816
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -24,39 +25,42 @@ buildGoModule {
> [...]
>    subPackages = [ "cmd/caddy" ];
>  
>    ldflags = [
> -    "-s" "-w"
> +    "-s"
> +    "-w"
>      "-X github.com/caddyserver/caddy/v2.CustomVersion=${version}"
>    ];

Done, thank you! I undid the `nixfmt-rfc-style` conversion and added the `nobadger` tag.
