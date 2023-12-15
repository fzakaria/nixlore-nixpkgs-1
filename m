From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayim: init at 1.1.0
Date: Fri, 15 Dec 2023 08:13:58 +0000
Message-ID: <274138.rc1427677560@nixpkgs.nixlore.dev>
In-Reply-To: <274138.rc1426803157@nixpkgs.nixlore.dev>
References: <274138@nixpkgs.nixlore.dev> <274138.rc1426803157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274138#discussion_r1427677560
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayim/default.nix b/pkgs/development/python-modules/mayim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sqlite = [
> +      aiosqlite
> +    ];
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    coverage

Usually we override it with substituteInPlace in preCheck.
