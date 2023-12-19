From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Tue, 19 Dec 2023 11:05:40 +0000
Message-ID: <275195.rc1431253247@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1430934286@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1430934286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1431253247
X-GitHub-Login: GaetanLepage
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

Oh, I just saw your other comment: switching back to MIT only.
