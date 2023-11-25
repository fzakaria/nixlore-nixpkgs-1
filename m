From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pgvector: 0.2.3 -> 0.2.4
Date: Sat, 25 Nov 2023 09:55:33 +0000
Message-ID: <269751.rc1404826150@nixpkgs.nixlore.dev>
In-Reply-To: <269751.patch.123039eb378b@nixpkgs.nixlore.dev>
References: <269751@nixpkgs.nixlore.dev> <269751.patch.123039eb378b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269751#discussion_r1404826150
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pydantic

👀 https://github.com/tiangolo/sqlmodel/pull/632
