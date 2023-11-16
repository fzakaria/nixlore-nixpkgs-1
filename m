From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pixel-ring: init at 0.1.0
Date: Thu, 16 Nov 2023 05:12:33 +0000
Message-ID: <267534.rc1395157938@nixpkgs.nixlore.dev>
In-Reply-To: <267534.patch.7618e17108bc@nixpkgs.nixlore.dev>
References: <267534@nixpkgs.nixlore.dev> <267534.patch.7618e17108bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267534#discussion_r1395157938
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixel-ring/default.nix b/pkgs/development/python-modules/pixel-ring/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pyusb
> +    spidev
> +  ];
> +
> +  doCheck = false; # no tests
> +

I'd be happy if you would add `pythonImportsCheck`.
