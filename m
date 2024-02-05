From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules.doRename: Add condition parameter
Date: Mon, 05 Feb 2024 17:28:57 +0000
Message-ID: <285612.rc1478617732@nixpkgs.nixlore.dev>
In-Reply-To: <285612.patch.29c7665003cd@nixpkgs.nixlore.dev>
References: <285612@nixpkgs.nixlore.dev> <285612.patch.29c7665003cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285612#discussion_r1478617732
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1256,7 +1256,7 @@ let
>        (opt.highestPrio or defaultOverridePriority)
>        (f opt.value);
>  
> -  doRename = { from, to, visible, warn, use, withPriority ? true }:
> +  doRename = { from, to, visible, warn, use, withPriority ? true, condition ? true }:

We don't have any docs for this function, but at least an inline comment here would be good
