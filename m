From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-24.05] keycloak: 24.0.5 -> 25.0.6
Date: Fri, 12 Jul 2024 00:22:55 +0000
Message-ID: <323480.rc1674865984@nixpkgs.nixlore.dev>
In-Reply-To: <323480.rc1671004886@nixpkgs.nixlore.dev>
References: <323480@nixpkgs.nixlore.dev> <323480.rc1671004886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323480#discussion_r1674865984
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
> @@ -7,7 +7,7 @@
>  , callPackage
>  , confFile ? null
>  , plugins ? [ ]
> -, extraFeatures ? [ ]
> +, extraFeatures ? [ "hostname:v1" ]

Doesn't work either.
