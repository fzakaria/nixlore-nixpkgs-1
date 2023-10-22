From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sun, 22 Oct 2023 08:34:31 +0000
Message-ID: <262469.rc1367862616@nixpkgs.nixlore.dev>
In-Reply-To: <262469.rc1367719935@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev> <262469.rc1367719935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#discussion_r1367862616
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    protobuf3
> +    tensorboard
> +  ];
> +};
> +
> +  meta = with lib; {
> +    description = "State-of-the-art diffusion in PyTorch and JAX";
> +    homepage = https://github.com/huggingface/diffusers;

ok will fix. what does this syntax mean if you don't mind me asking?
