From: "xan-verse" <xan-verse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add sxwm window manager as a new package
Date: Mon, 19 May 2025 13:30:34 +0000
Message-ID: <408696.rc2095721986@nixpkgs.nixlore.dev>
In-Reply-To: <408696.rc2095607778@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev> <408696.rc2095607778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696#discussion_r2095721986
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +	buildInputs = [
> +		libX11
> +		libXinerama
> +		libXcursor
> +	];
> +
> +	installPhase = "make install PREFIX=$out";

this seems to be the last one. thank you so much for your help!! :D
