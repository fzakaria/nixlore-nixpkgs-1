From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weather-fetch: init at 1.0.0
Date: Mon, 02 Jun 2025 13:18:55 +0000
Message-ID: <413215.rc2121131648@nixpkgs.nixlore.dev>
In-Reply-To: <413215.patch.d6f8561b7aed@nixpkgs.nixlore.dev>
References: <413215@nixpkgs.nixlore.dev> <413215.patch.d6f8561b7aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413215#discussion_r2121131648
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16968,4 +16968,5 @@ with pkgs;
>    davis = callPackage ../by-name/da/davis/package.nix {
>      php = php83; # https://github.com/tchapi/davis/issues/195
>    };
> +  weather-fetch = callPackage ../tools/misc/weather-fetch { };

If you add your package to `by-name`, you don't have to list it in `all-packages.nix`
