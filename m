From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Mon, 15 Jul 2024 19:39:38 +0000
Message-ID: <326398.rc1678305659@nixpkgs.nixlore.dev>
In-Reply-To: <326398.rc1678000393@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev> <326398.rc1678000393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#discussion_r1678305659
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -206,6 +206,9 @@
>  - The `services.mxisd` module has been removed as both [mxisd](https://github.com/kamax-matrix/mxisd) and [ma1sd](https://github.com/ma1uta/ma1sd) are not maintained any longer.
>    Consequently the package `pkgs.ma1sd` has also been removed.
>  
> +- `python3.pkgs.etebase-server` has been removed, as it isn't shipped as python package by upstream and no users are known.

Thanks for your review! Do you mean we *should* not add this? It seems to a relevant, user-visible change to effectively drop a package?
