From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: unstable-2023-04-23 -> unstable-2023-10-22; harec: unstable-2023-04-23 -> unstable-2023-10-23
Date: Thu, 23 Nov 2023 12:53:32 +0000
Message-ID: <266456.rc1403348271@nixpkgs.nixlore.dev>
In-Reply-To: <266456.patch.fbbff51a1c67@nixpkgs.nixlore.dev>
References: <266456@nixpkgs.nixlore.dev> <266456.patch.fbbff51a1c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266456#discussion_r1403348271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/hare/default.nix b/pkgs/development/compilers/hare/hare/default.nix
> @@ -4,23 +4,23 @@
> [...]
> +  #, qbe # We use harec's override of qbe until 1.2 is released
>  , scdoc
> -, substituteAll
>  }:
>  
>  let
>    inherit (harePackages) harec;
> +  qbe = harec.qbeUnstable;

```suggestion
  # we use harec's override of qbe until 1.2 is released
  qbe = harec.qbeUnstable;
```
