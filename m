From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Fri, 01 Aug 2025 03:40:46 +0000
Message-ID: <423177.rc2246830120@nixpkgs.nixlore.dev>
In-Reply-To: <423177.rc2246648432@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.rc2246648432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2246830120
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      --prefix PATH : "${pythonEnv}/bin" \
> +      --prefix PYTHONPATH : "${pythonEnv}/${pythonEnv.sitePackages}"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A collection of color schemes for terminal emulators";

Thanks
