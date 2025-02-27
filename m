From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: init at 0.4.0
Date: Thu, 27 Feb 2025 22:48:19 +0000
Message-ID: <384848.rc1974451859@nixpkgs.nixlore.dev>
In-Reply-To: <384848.rc1972387754@nixpkgs.nixlore.dev>
References: <384848@nixpkgs.nixlore.dev> <384848.rc1972387754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384848#discussion_r1974451859
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/air-formatter/package.nix b/pkgs/by-name/ai/air-formatter/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-EnvhqAZK76O6g99OgLruQDBUe9m9bn5ier3bgHI/f+A=";
> +
> +  useNextest = true;
> +
> +  meta = {
> +    description = "An extremely fast R code formatter";
> +    homepage = "https://posit-dev.github.io/air";

The intention is to point to the homepage not the source repository.
