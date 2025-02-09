From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softflowd: init at 1.1.1
Date: Sun, 09 Feb 2025 23:42:32 +0000
Message-ID: <379809.rc1948270382@nixpkgs.nixlore.dev>
In-Reply-To: <379809.patch.5d6a9de30a5a@nixpkgs.nixlore.dev>
References: <379809@nixpkgs.nixlore.dev> <379809.patch.5d6a9de30a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379809#discussion_r1948270382
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softflowd/package.nix b/pkgs/by-name/so/softflowd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    autoreconfHook
> +  ];
> +
> +  buildInputs = [
> +    libpcap
> +  ];
> +
> +  meta = with lib; {

please remove with lib; as it increases nix eval times and is now discouraged
