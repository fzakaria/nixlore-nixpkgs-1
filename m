From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Thu, 10 Jul 2025 16:50:10 +0000
Message-ID: <418507.rc2198236516@nixpkgs.nixlore.dev>
In-Reply-To: <418507.rc2172275804@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.rc2172275804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2198236516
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

The tests depend on vcrpy 2.0.1. The current version in nixpkgs, 7.0.0, is incompatible with the tests.

Should I just not run the tests, or use overrideAttrs to get vcrpy 2.0.1?
