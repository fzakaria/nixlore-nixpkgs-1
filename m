From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 27 Nov 2024 09:51:13 +0000
Message-ID: <332699.rc1860344059@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1858730714@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1858730714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1860344059
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/exchange.nix b/nixos/modules/services/finance/taler/exchange.nix
> @@ -0,0 +1,148 @@
> [...]
> +    "secmod-eddsa"
> +    "secmod-rsa"
> +  ];
> +in
> +
> +{
> +  imports = [
> +    (import ./common.nix { inherit talerComponent servicesDB servicesNoDB; })

@dali99 do you have a link to the PR, for more context?
