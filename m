From: "zimeg" <zimeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-wd: init at 0.7.0
Date: Sun, 19 May 2024 07:15:06 +0000
Message-ID: <312784.rc1605964563@nixpkgs.nixlore.dev>
In-Reply-To: <312784.rc1605933357@nixpkgs.nixlore.dev>
References: <312784@nixpkgs.nixlore.dev> <312784.rc1605933357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312784#discussion_r1605964563
X-GitHub-Login: zimeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14981,6 +14981,8 @@ with pkgs;
>  
>    zsh-vi-mode = callPackage ../shells/zsh/zsh-vi-mode { };
>  
> +  zsh-wd = callPackage ../shells/zsh/zsh-wd { };
> +

Thanks for checking this - updated! Wasn't sure if that still applied with the other plugins being here 😅
