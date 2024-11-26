From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Tue, 26 Nov 2024 05:41:48 +0000
Message-ID: <358941.rc1857814567@nixpkgs.nixlore.dev>
In-Reply-To: <358941.rc1857409722@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev> <358941.rc1857409722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#discussion_r1857814567
X-GitHub-Login: hustlerone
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

yes, unl0kr has been part of this suite for quite a while already
