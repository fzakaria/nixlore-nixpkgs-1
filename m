From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Sat, 09 Nov 2024 01:57:26 +0000
Message-ID: <349149.rc1835202150@nixpkgs.nixlore.dev>
In-Reply-To: <349149.rc1803846562@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.rc1803846562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1835202150
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    yarnConfigHook
> +    yarnBuildHook
> +    nodejs
> +    # For yaml parsing
> +    yq-go
> +  ];
> +  doDist = false;
> +  meta = {

It's preferred to avoid usage of `with x;`. There's just a lot of tech debt out there.
