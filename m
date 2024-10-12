From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crow: init at 1.2
Date: Sat, 12 Oct 2024 20:07:02 +0000
Message-ID: <348112.rc1797769770@nixpkgs.nixlore.dev>
In-Reply-To: <348112.rc1797768148@nixpkgs.nixlore.dev>
References: <348112@nixpkgs.nixlore.dev> <348112.rc1797768148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348112#discussion_r1797769770
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow/package.nix b/pkgs/by-name/cr/crow/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "A Fast and Easy to use microframework for the web";
> +    homepage = "https://crowcpp.org/";
> +    maintainers = with maintainers; [ l33tname ];
> +    platforms = platforms.all;
> +    license = licenses.bsd3;

I lifted that from [pkgs/development/libraries/argparse/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/argparse/default.nix) is there a link or something explaining why i should not use `with` there?
