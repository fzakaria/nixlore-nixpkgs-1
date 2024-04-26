From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Fri, 26 Apr 2024 03:28:50 +0000
Message-ID: <304943.rc1580438639@nixpkgs.nixlore.dev>
In-Reply-To: <304943.rc1580056749@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.rc1580056749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580438639
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    protobuf
> +    pycryptodomex
> +    requests
> +    six
> +    vdf
> +    win-inet-pton
> +  ];
> +

most did not, seems i forgot to go back and check which deps had tests
