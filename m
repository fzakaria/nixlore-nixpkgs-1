From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Wed, 11 Sep 2024 15:28:47 +0000
Message-ID: <314248.rc1754962750@nixpkgs.nixlore.dev>
In-Reply-To: <314248.patch.3049c67f7369@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.patch.3049c67f7369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1754962750
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    else
> +      ''
> +        cd src
> +
> +        # needed for ruby to read files as utf-8
> +        export LANG=C.UTF-8
> +        export LANGUAGE=C.UTF-8
> +        export LC_ALL=C.UTF-8

The repo no longer uses ruby scripts, so this shouldn't be necessary anymore.
