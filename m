From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Fri, 25 Oct 2024 12:26:59 +0000
Message-ID: <316862.rc1816590744@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1816590744
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -45,158 +47,263 @@ let
> [...]
> -  /* Creates an Option attribute set for a boolean value option i.e an
> -     option to be toggled on or off:
> +  /**
> +    Creates an Option attribute set for a boolean value option i.e an
> +    option to be toggled on or off.
> +
> +    default
> +    : `false`

```suggestion
   Create an option declaration with a default value of ´false´, and can be defined to ´true´.
```
