From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add FSMRMP font package
Date: Sat, 30 Dec 2023 06:18:17 +0000
Message-ID: <277602.rc1438478686@nixpkgs.nixlore.dev>
In-Reply-To: <277602.r1799454372@nixpkgs.nixlore.dev>
References: <277602@nixpkgs.nixlore.dev> <277602.r1799454372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277602#discussion_r1438478686
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fsmrmp/default.nix b/pkgs/data/fonts/fsmrmp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  notosrc = fetchurl {
> +    url = "https://fonts.google.com/download?family=Noto%20Emoji";
> +    hash = "sha256-nYy685h/gd3G66k50Ts5CFjs4De8CgJWYiSnGfeXJvE=";
> +  };
> +  isfitsrc = fetchurl {
> +    url = "https://github.com/uwabami/isfit-plus/raw/master/dists/isfit-plus.ttf";
> +    hash = "sha256-evL7bpTxTsReyrhKMqdp/fe4bus1EEVDi2FheyZzRlw=";
> +  };

Move this to a `let` section instead
