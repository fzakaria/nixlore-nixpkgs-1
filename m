From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.anything: Add functionArgs
Date: Fri, 15 Dec 2023 03:18:24 +0000
Message-ID: <266105.rc1427507949@nixpkgs.nixlore.dev>
In-Reply-To: <266105.patch.78d4dcf74826@nixpkgs.nixlore.dev>
References: <266105@nixpkgs.nixlore.dev> <266105.patch.78d4dcf74826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266105#discussion_r1427507949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -36,6 +38,7 @@ let
>      filterAttrs
>      hasAttr
>      mapAttrs
> +    mapAttrsToList

```suggestion
```

Doesn't seem to be used.
