From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.openllm: 0.5.7 -> 0.6.10; python312Packages.bentoml: 1.2.18 -> 1.3.3
Date: Sun, 25 Aug 2024 13:32:17 +0000
Message-ID: <336924.rc1730349375@nixpkgs.nixlore.dev>
In-Reply-To: <336924.rc1729787451@nixpkgs.nixlore.dev>
References: <336924@nixpkgs.nixlore.dev> <336924.rc1729787451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336924#discussion_r1730349375
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openllm/package.nix b/pkgs/by-name/op/openllm/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  # no tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "openllm" ];
> +
> +  meta = with lib; {

good catch, thanks.
