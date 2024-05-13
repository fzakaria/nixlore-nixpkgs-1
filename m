From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari-lightbulb: init at 2.3.5
Date: Mon, 13 May 2024 09:02:07 +0000
Message-ID: <310981.rc1598123622@nixpkgs.nixlore.dev>
In-Reply-To: <310981.rc1597608003@nixpkgs.nixlore.dev>
References: <310981@nixpkgs.nixlore.dev> <310981.rc1597608003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310981#discussion_r1598123622
X-GitHub-Login: nicoonoclaste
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

> I added the comment because I've had `meta.license` be challenged by reviewers before, especially in non-obvious cases.

Much appreciated, it does save some effort when reviewing  :heart: 
Plus, I think it's generally a good idea to document the reason for something non-obvious.  :)
