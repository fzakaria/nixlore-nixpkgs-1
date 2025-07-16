From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.*: fix Coq shims
Date: Wed, 16 Jul 2025 10:53:37 +0000
Message-ID: <425023.rc2209989240@nixpkgs.nixlore.dev>
In-Reply-To: <425023.patch.47e8a7b71ed3@nixpkgs.nixlore.dev>
References: <425023@nixpkgs.nixlore.dev> <425023.patch.47e8a7b71ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425023#discussion_r2209989240
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
> @@ -2,85 +2,62 @@
> [...]
>    mkCoqDerivation,
>    coq,
> -  rocqPackages_9_0,
> -  rocqPackages_9_1,
> -  rocqPackages,
>    stdlib,
>    version ? null,
>  }:

```suggestion
}@args:
```
