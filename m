From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faad2: 2.10.1 -> 2.11.0
Date: Tue, 14 Nov 2023 13:28:37 +0000
Message-ID: <266891.rc1392583414@nixpkgs.nixlore.dev>
In-Reply-To: <266891.patch.2377882c2e24@nixpkgs.nixlore.dev>
References: <266891@nixpkgs.nixlore.dev> <266891.patch.2377882c2e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266891#discussion_r1392583414
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/faad2/default.nix b/pkgs/development/libraries/faad2/default.nix
> @@ -13,19 +13,42 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-k7y12OwCn3YkNZY9Ov5Y9EQtlrZh6oFUzM27JDR960w=";
> +    hash = "sha256-fp8RGG9HQOcyudTA9osGaI3oVIY8vo8vhJtd04+wNKc=";
>    };
>  
> -  configureFlags = []
> -    ++ lib.optional drmSupport "--with-drm";
> +  patches = [

btw, [faad2 2.11.1](https://github.com/knik0/faad2/releases/tag/2.11.1) was released a few hours ago, and it includes these patches and builds the shared library by default
