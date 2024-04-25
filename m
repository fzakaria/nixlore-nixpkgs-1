From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 25 Apr 2024 20:00:03 +0000
Message-ID: <304943.rc1580056749@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.d892457cb078@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.d892457cb078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580056749
X-GitHub-Login: SuperSandro2000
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

Require the tests a internet connection?
