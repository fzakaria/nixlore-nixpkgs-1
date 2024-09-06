From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.ranger-nvim: fix wrong patching
Date: Fri, 06 Sep 2024 17:33:22 +0000
Message-ID: <340102.rc1747488935@nixpkgs.nixlore.dev>
In-Reply-To: <340102.rc1747440985@nixpkgs.nixlore.dev>
References: <340102@nixpkgs.nixlore.dev> <340102.rc1747440985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340102#discussion_r1747488935
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1459,7 +1459,7 @@
>      patches = [ ./patches/ranger.nvim/fix-paths.patch ];
>  
>      postPatch = ''
> -      substituteInPlace lua/ranger-nvim.lua --replace '@ranger@' ${ranger}
> +      substituteInPlace lua/ranger-nvim.lua --replace '@ranger@' ${ranger}/bin/ranger

Will know in the future
