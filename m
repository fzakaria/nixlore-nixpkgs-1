From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.backtesting: init at 0.6.3
Date: Sat, 08 Mar 2025 18:22:56 +0000
Message-ID: <388260.rc1986129333@nixpkgs.nixlore.dev>
In-Reply-To: <388260.patch.a3f57452168c@nixpkgs.nixlore.dev>
References: <388260@nixpkgs.nixlore.dev> <388260.patch.a3f57452168c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388260#discussion_r1986129333
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backtesting/default.nix b/pkgs/development/python-modules/backtesting/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = {
> +    description = "Backtest trading strategies in Python";
> +    homepage = "https://kernc.github.io/backtesting.py/";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ appleboblin ];
> +  };
> +}

I think you are missing a line ending here
