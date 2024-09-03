From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: 8.2-unstable-2024-07-01 -> 8.2-unstable-2024-08-30
Date: Tue, 03 Sep 2024 02:18:56 +0000
Message-ID: <338912.rc1741351993@nixpkgs.nixlore.dev>
In-Reply-To: <338912.patch.2edb44724544@nixpkgs.nixlore.dev>
References: <338912@nixpkgs.nixlore.dev> <338912.patch.2edb44724544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338912#discussion_r1741351993
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -4,23 +4,26 @@
> [...]
> -    rev = "b8fe9323e7606709d692976a7fe7d2455b328bc6";
> -    hash = "sha256-bXeoWg1ZukXv+6ZNeRc8gGNsbtBztyW5lpfK0lQK+DE=";
> +    rev = "404652dfca5d6708e3a03e78b7e467550a4f7b62";
> +    hash = "sha256-VJLMnQpW24OXlCmLoAAkyNMtplzS+NKpUJzLHklkizU=";
>    };
>  
> -  buildInputs = (previousAttrs.buildInputs or [ ]) ++ [ pcre ];
> +  buildInputs = (previousAttrs.buildInputs or []) ++ [pcre];

Please remove the unnecessary formatting changes. These would be overwritten by a nixfmt anyway.
