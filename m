From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geis: fix build
Date: Tue, 29 Oct 2024 14:39:55 +0000
Message-ID: <352096.rc1820939120@nixpkgs.nixlore.dev>
In-Reply-To: <352096.rc1820887447@nixpkgs.nixlore.dev>
References: <352096@nixpkgs.nixlore.dev> <352096.rc1820887447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352096#discussion_r1820939120
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geis/package.nix b/pkgs/by-name/ge/geis/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Library for input gesture recognition";
> +    homepage = "https://launchpad.net/geis";
> +    license = lib.licenses.gpl2;
> +    platforms = lib.platforms.linux;
> +  };

Yeah, looks like a toolkit. Thanks for checking.
