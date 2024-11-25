From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ls: init at 0.4.0
Date: Mon, 25 Nov 2024 15:55:53 +0000
Message-ID: <351508.rc1856863006@nixpkgs.nixlore.dev>
In-Reply-To: <351508.rc1855455215@nixpkgs.nixlore.dev>
References: <351508@nixpkgs.nixlore.dev> <351508.rc1855455215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351508#discussion_r1856863006
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ls/package.nix b/pkgs/by-name/ri/rime-ls/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "Language server for Rime input method engine";
> +    homepage = "https://github.com/wlh320/rime-ls";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ definfo ];
> +  };

Thanks for reminding.
