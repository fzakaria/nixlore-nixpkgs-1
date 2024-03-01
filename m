From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decent-sampler: 1.9.4 -> 1.10.0
Date: Fri, 01 Mar 2024 13:23:04 +0000
Message-ID: <291377.rc1508994379@nixpkgs.nixlore.dev>
In-Reply-To: <291377.rc1508938562@nixpkgs.nixlore.dev>
References: <291377@nixpkgs.nixlore.dev> <291377.rc1508938562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291377#discussion_r1508994379
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -10,22 +13,44 @@
> [...]
> +        icon = "decent-sampler";
> +        exec = "decent-sampler";
> +        categories = [ "Audio" "AudioVideo" ];
> +      })
> +    ];
> +
>      installPhase = ''
> +

Thanks!
