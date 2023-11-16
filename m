From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.towncrier: 23.6.0 -> 23.11.0
Date: Thu, 16 Nov 2023 17:39:03 +0000
Message-ID: <267397.rc1396108633@nixpkgs.nixlore.dev>
In-Reply-To: <267397.rc1392237084@nixpkgs.nixlore.dev>
References: <267397@nixpkgs.nixlore.dev> <267397.rc1392237084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267397#discussion_r1396108633
X-GitHub-Login: fabaff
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

Indeed, thanks.
