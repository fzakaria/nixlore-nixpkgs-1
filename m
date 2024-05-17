From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] The great python3.8 purge [0] (python < 3.5)
Date: Fri, 17 May 2024 08:16:10 +0000
Message-ID: <312281.rc1604533835@nixpkgs.nixlore.dev>
In-Reply-To: <312281.patch.b5bc9b45bf0c@nixpkgs.nixlore.dev>
References: <312281@nixpkgs.nixlore.dev> <312281.patch.b5bc9b45bf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312281#discussion_r1604533835
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -184,6 +184,7 @@ mapAliases ({
>    foundationdb60 = throw "foundationdb60 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
>    foundationdb61 = throw "foundationdb61 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
>    functorch = throw "functorch is now part of the torch package and has therefore been removed. See https://github.com/pytorch/functorch/releases/tag/v1.13.0 for more info."; # added 2022-12-01
> +  functools32 = throw "functool32 was removed from nixpkgs, because python 3.2 has reach end of life in early 2016"; # added 2024-05-16

```suggestion
  functools32 = throw "functool32 was removed from nixpkgs, because Python 2.7 has reached end of life in early 2020"; # added 2024-05-16
```

> Backport of the functools module from Python 3.2.3 for use on 2.7 and PyPy.
