From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Sat, 08 Feb 2025 20:23:16 +0000
Message-ID: <380092.rc1947941569@nixpkgs.nixlore.dev>
In-Reply-To: <380092.rc1946543815@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev> <380092.rc1946543815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#discussion_r1947941569
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
> @@ -37,7 +37,7 @@
>    settings ? { },
>    plugins ? { },
>    flavors ? { },
> -  initLua ? null,
> +  mainLua ? null,

If I'm right on https://github.com/NixOS/nixpkgs/pull/380092#issuecomment-2645927562, then we clearly need both. Should there be a warning message at all, then?
