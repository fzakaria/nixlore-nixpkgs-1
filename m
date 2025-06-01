From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sun, 01 Jun 2025 08:33:28 +0000
Message-ID: <412746.rc2118881631@nixpkgs.nixlore.dev>
In-Reply-To: <412746.rc2118254161@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.rc2118254161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2118881631
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10236,6 +10236,21 @@ with pkgs;
> [...]
> +
> +    - `apacheHttpd`: The apache-httpd package to build packages for
> +    - `self`: The scope to use when using `pkgs.newScope`. This should generally be the same value as `apacheHttpd`.
> +
> +    # Examples
> +
> +    ```nix
> +    myApachePackages = apachapacheHttpdPackagesFor apacheHttpd apaapacheHttpd

Fixed.
