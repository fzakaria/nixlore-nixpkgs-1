From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.php-cs-fixer: 3.58.1 -> 3.64.0
Date: Tue, 29 Oct 2024 06:36:35 +0000
Message-ID: <352033.rc1820166245@nixpkgs.nixlore.dev>
In-Reply-To: <352033.rc1820143042@nixpkgs.nixlore.dev>
References: <352033@nixpkgs.nixlore.dev> <352033.rc1820143042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352033#discussion_r1820166245
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-cs-fixer/default.nix b/pkgs/development/php-packages/php-cs-fixer/default.nix
> @@ -4,21 +4,19 @@
> [...]
>      repo = "PHP-CS-Fixer";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-MBNFTHhApANDeHY0tTKbIP2EfVDH7mxwA42PKihzPug=";
> +    hash = "sha256-N2m3U0HjwQtm7loqYfEl7kstqljXC8evp6GEh+Cd9Hs=";
>    };
>  
> -  # Missing `composer.lock` from the repository.
> -  # Issue open at https://github.com/PHP-CS-Fixer/PHP-CS-Fixer/issues/7590

Sure, I put it back and reworded it a bit to reflect that the issue is no longer open.
