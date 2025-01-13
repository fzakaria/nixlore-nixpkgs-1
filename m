From: "da-luce" <da-luce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Mon, 13 Jan 2025 02:07:12 +0000
Message-ID: <373316.rc1912600255@nixpkgs.nixlore.dev>
In-Reply-To: <373316.rc1912588962@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev> <373316.rc1912588962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#discussion_r1912600255
X-GitHub-Login: da-luce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astroterm/package.nix b/pkgs/by-name/as/astroterm/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    mkdir -p data
> +    cp ${bsc5File} data/bsc5
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    meson test
> +  '';

Yup you're correct. Removed
