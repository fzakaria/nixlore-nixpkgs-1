From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Mon, 25 Nov 2024 22:11:34 +0000
Message-ID: <358941.rc1857409722@nixpkgs.nixlore.dev>
In-Reply-To: <358941.patch.b5442735ff0f@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev> <358941.patch.b5442735ff0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#discussion_r1857409722
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buffybox/package.nix b/pkgs/by-name/bu/buffybox/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A suite of graphical applications for the terminal";
> +    homepage = "https://gitlab.postmarketos.org/postmarketOS/buffybox";
> +    license = licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ colinsane ];
> +    platforms = platforms.linux;
> +  };

I assume that in your opinion `buffyboard` can not be considered the main program since one may also want to use `unl0kr`. Is that correct? Just making sure that you deliberately did not specify `meta.mainProgram`.
