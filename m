From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Sat, 12 Jul 2025 16:05:32 +0000
Message-ID: <418507.rc2202785890@nixpkgs.nixlore.dev>
In-Reply-To: <418507.rc2172275804@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.rc2172275804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2202785890
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    urllib3
> +    vdf
> +    gevent
> +    protobuf
> +    gevent-eventemitter
> +    cachetools
> +  ];
> +

I don't think it's worth it. That old version of vcrpy depends on a collections class that's been removed since 3.9.
