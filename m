From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Wed, 03 Jan 2024 21:35:21 +0000
Message-ID: <277966.rc1440979620@nixpkgs.nixlore.dev>
In-Reply-To: <277966.rc1439041044@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.rc1439041044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1440979620
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ perl538Packages.LocaleGettext ];
> +
> +  makeFlags = [
> +    "PREFIX=$out"
> +  ];
> +
> +  configurePlatforms = [ "build" ];

Then you can remove the line above. 

```suggestion
```
