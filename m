From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] missidentify: init at 1.0
Date: Sat, 27 Apr 2024 08:30:59 +0000
Message-ID: <289535.rc1581759720@nixpkgs.nixlore.dev>
In-Reply-To: <289535.rc1581750264@nixpkgs.nixlore.dev>
References: <289535@nixpkgs.nixlore.dev> <289535.rc1581750264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289535#discussion_r1581759720
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/missidentify/package.nix b/pkgs/by-name/mi/missidentify/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/missidentify/missidentify/missidentify-${finalAttrs.version}/missidentify-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-nnIRN8hpKM0IZCe0HUrrJGrxvBYKeBmdU168rlo8op0=";
> +  };
> +
> +  patches = [
> +    # define PATH_MAX variable to fix a FTBFS in Hurd.
> +    (fetchurl {

Sorry, what is "static patch" and "dynamic patch"?
