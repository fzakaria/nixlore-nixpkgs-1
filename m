From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Fri, 25 Oct 2024 12:38:04 +0000
Message-ID: <316862.rc1816607072@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1816607072
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -45,158 +47,263 @@ let
> [...]
> +      : Optional default value used when no definition is given in the configuration.
> +      
> +        _Default:_ None, when the option is evaluated an error is thrown.
> +
> +
> +
> +      `defaultText`
> +      : Optional textual representation of the default, for the manual.

```suggestion
      : Substitute for documenting the `default`, if evaluating the default value during documentation rendering is not possible.
      : Can be any nix value that evaluates.
```
