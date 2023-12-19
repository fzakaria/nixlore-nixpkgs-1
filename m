From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Tue, 19 Dec 2023 05:35:32 +0000
Message-ID: <275195.rc1430934286@nixpkgs.nixlore.dev>
In-Reply-To: <275195.patch.22f14055afdf@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.patch.22f14055afdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1430934286
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  ]
> +  ++ passthru.optional-dependencies.checkpointing
> +  ;
> +
> +  meta = with lib; {
> +    description = "A modular, primitive-first, python-first PyTorch library for Reinforcement Learning";
> +    homepage = "https://github.com/pytorch/rl";
> +    license = licenses.mit;

Is it a dual license for MIT and BSD?
https://github.com/pytorch/rl/blob/1bb192e0f3ad9e7b8c6fa769bfa3bb9d82ca4f29/setup.py#L230
https://github.com/pytorch/rl/blob/1bb192e0f3ad9e7b8c6fa769bfa3bb9d82ca4f29/setup.py#L257C42-L257C42
