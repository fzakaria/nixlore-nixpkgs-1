From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gotify: init at 0.6.0
Date: Sun, 16 Feb 2025 18:07:24 +0000
Message-ID: <382608.rc1957382008@nixpkgs.nixlore.dev>
In-Reply-To: <382608.patch.96945e6d111f@nixpkgs.nixlore.dev>
References: <382608@nixpkgs.nixlore.dev> <382608.patch.96945e6d111f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382608#discussion_r1957382008
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotify/default.nix b/pkgs/development/python-modules/gotify/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    websockets
> +  ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/d-k-bo/python-gotify/releases/tag/v${version}";
> +    description = "Python library to access your gotify server";
> +    homepage = "https://github.com/d-k-bo/python-gotify";
> +    license = licenses.mit;

every new package requires a maintainers. Please add yourself or find a willing adopter
