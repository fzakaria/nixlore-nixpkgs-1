From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Fri, 07 Feb 2025 23:29:03 +0000
Message-ID: <380092.rc1947319742@nixpkgs.nixlore.dev>
In-Reply-To: <380092.rc1946543815@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev> <380092.rc1946543815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#discussion_r1947319742
X-GitHub-Login: khaneliman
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

Did something similar in HM https://github.com/nix-community/home-manager/pull/6416
