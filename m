From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.towncrier: 23.6.0 -> 23.11.0
Date: Tue, 14 Nov 2023 09:09:31 +0000
Message-ID: <267397.rc1392237084@nixpkgs.nixlore.dev>
In-Reply-To: <267397.patch.85f67350b174@nixpkgs.nixlore.dev>
References: <267397@nixpkgs.nixlore.dev> <267397.patch.85f67350b174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267397#discussion_r1392237084
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/towncrier/default.nix b/pkgs/development/python-modules/towncrier/default.nix
> @@ -1,38 +1,52 @@
> [...]
> +
>    propagatedBuildInputs = [
>      click
>      click-default-group
>      incremental
>      jinja2
> -    toml
>      setuptools

We don't need `setuptools` and `click-default-group` either, do we?
https://github.com/twisted/towncrier/blob/503b499a1ddb13d6c526e5d5511767e53d809e68/pyproject.toml#L31-L37
