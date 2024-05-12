From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari-lightbulb: init at 2.3.5
Date: Sun, 12 May 2024 10:33:05 +0000
Message-ID: <310981.rc1597608003@nixpkgs.nixlore.dev>
In-Reply-To: <310981.patch.f01605e9d58c@nixpkgs.nixlore.dev>
References: <310981@nixpkgs.nixlore.dev> <310981.patch.f01605e9d58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310981#discussion_r1597608003
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari-lightbulb/default.nix b/pkgs/development/python-modules/hikari-lightbulb/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    description = "A command handler for Hikari, the Python Discord API wrapper library";
> +    longDescription = ''
> +      Lightbulb is designed to be an easy to use command handler library that integrates with the Discord API wrapper library for Python, Hikari.
> +
> +      This library aims to make it simple for you to make your own Discord bots and provide all the utilities and functions you need to help make this job easier.
> +    '';
> +    homepage = "https://hikari-lightbulb.readthedocs.io/en/latest/";
> +    # https://github.com/tandemdude/hikari-lightbulb/blob/d87df463488d1c1d947144ac0bafa4304e12ddfd/setup.py#L68

i dont think that is needed, tho we could create a issue upstream, that their github license file and the setup.py and the readme.md are claiming to be LGPL-3.0 only, whilst github shows GPL due having a license file with GPL3 in repo.
