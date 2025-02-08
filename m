From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Sat, 08 Feb 2025 20:26:28 +0000
Message-ID: <380092.rc1947942354@nixpkgs.nixlore.dev>
In-Reply-To: <380092.rc1946543815@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev> <380092.rc1946543815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#discussion_r1947942354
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

 There’s an entry file ‘init.lua’ for the yazi config and each plugin has its own ‘main.lua’ inside its own folder
