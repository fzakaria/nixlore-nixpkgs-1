From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ts-warp: init 1.5.4
Date: Wed, 11 Sep 2024 20:10:32 +0000
Message-ID: <334469.rc1755521955@nixpkgs.nixlore.dev>
In-Reply-To: <334469.rc1715966012@nixpkgs.nixlore.dev>
References: <334469@nixpkgs.nixlore.dev> <334469.rc1715966012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334469#discussion_r1755521955
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/ts-warp/package.nix b/pkgs/by-name/ts/ts-warp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-iozjUHdiiP9Wg86W/LGUucd3sLC8gHMcYAbyAHT7WrQ=";
> +  };
> +
> +  nativeBuildInputs = [ which ];
> +
> +  PREFIX = "$(out)";
> +
> +  installFlags = [ "PREFIX=$(out)" ];

That seems to have worked (tested on both NixOS and MacOS)! Sorry for the delay, missed the notification.
