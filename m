From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsukimi: init at 0.12.2
Date: Sat, 21 Sep 2024 15:32:47 +0000
Message-ID: <343517.rc1769601042@nixpkgs.nixlore.dev>
In-Reply-To: <343517.rc1769600279@nixpkgs.nixlore.dev>
References: <343517@nixpkgs.nixlore.dev> <343517.rc1769600279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343517#discussion_r1769601042
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +  meta = with pkgs.lib; {
> +    description = "A simple third-party Emby client";
> +    homepage = "https://github.com/tsukinaha/tsukimi";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [ merrkry ];
> +  };

I forgot to check if others had reviewed it before submitting, sorry, Aleksanaa-san's review has similar request changes, so please use that.
