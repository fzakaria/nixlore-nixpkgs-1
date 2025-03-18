From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-redis: init at 2.2.0
Date: Tue, 18 Mar 2025 07:42:01 +0000
Message-ID: <389811.rc2000390462@nixpkgs.nixlore.dev>
In-Reply-To: <389811.patch.1bf0add4540a@nixpkgs.nixlore.dev>
References: <389811@nixpkgs.nixlore.dev> <389811.patch.1bf0add4540a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389811#discussion_r2000390462
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-redis/package.nix b/pkgs/by-name/gu/guile-redis/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    guile
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ guile ];
> +

```suggestion

  passthru = {
    updateScript = nix-update-script { };
  };

```
