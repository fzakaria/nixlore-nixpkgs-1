From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sun, 22 Oct 2023 08:34:56 +0000
Message-ID: <262469.rc1367862687@nixpkgs.nixlore.dev>
In-Reply-To: <262469.rc1367719970@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev> <262469.rc1367719970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#discussion_r1367862687
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  training = [
> +    jinja2
> +    accelerate
> +    datasets
> +    protobuf3
> +    tensorboard
> +  ];
> +};

Maybe it is about indentation.
