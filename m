From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 12:27:34 +0000
Message-ID: <316862.rc1624370568@nixpkgs.nixlore.dev>
In-Reply-To: <316862.rc1624239207@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.rc1624239207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624370568
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -45,158 +47,262 @@ let
> [...]
> -  /* Creates an Option attribute set for a boolean value option i.e an
> -     option to be toggled on or off:
> +  /**
> +    Creates an Option attribute set for a boolean value option i.e an
> +    option to be toggled on or off.
> +
> +    default
> +    : `false`

Sorry i dont get it. :question: 

This is definition list syntax for commonmark which is a convention used in all of nixpkgs commonmark. Which gets rendered nicely in the documentation.

Wouldn't a user want to know the default of `mkEnableOption` ? What is your proposed alternative here?
