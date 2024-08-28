From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Wed, 28 Aug 2024 08:48:29 +0000
Message-ID: <335998.rc1734262986@nixpkgs.nixlore.dev>
In-Reply-To: <335998.rc1734242205@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev> <335998.rc1734242205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#discussion_r1734262986
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,66 +1,100 @@
> [...]
> +    license = lib.licenses.gpl3Only;
>      mainProgram = "clash-verge";
> -    maintainers = with lib.maintainers; [ Guanran928 ];
> +    maintainers = with lib.maintainers; [
> +      Guanran928
> +      bot-wxt1221
> +    ];
>      platforms = [ "x86_64-linux" ];

@Aleksanaa darwin should be diffrent. I can't test anyway.

I guess aarch64-linux will work. I will test it later on vms
