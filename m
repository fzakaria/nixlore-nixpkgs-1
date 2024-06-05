From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 05 Jun 2024 18:10:37 +0000
Message-ID: <310088.rc1628209459@nixpkgs.nixlore.dev>
In-Reply-To: <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev> <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#discussion_r1628209459
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -511,6 +511,7 @@ in {
>    loki = handleTest ./loki.nix {};
>    luks = handleTest ./luks.nix {};
>    lvm2 = handleTest ./lvm2 {};
> +  lxc = handleTest ./lxc/default.nix {};

```suggestion
  lxc = handleTest ./lxc {};
```

Nix loads `default.nix` by default.
