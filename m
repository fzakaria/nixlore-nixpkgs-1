From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] color-scheme-generator: init at 0.9.2.1
Date: Mon, 09 Dec 2024 02:11:48 +0000
Message-ID: <362977.rc1875181663@nixpkgs.nixlore.dev>
In-Reply-To: <362977.r2487495499@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev> <362977.r2487495499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977#discussion_r1875181663
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-tSoM6MP58vOoKRMQjNq8nKMiVTfS9N/mckchAPcUM0g=";
> +  };
> +
> +  cargoHash = "sha256-A8ld2c8ZcqaZN29Fz085FQy8UpugIDMOKT01r+SfCcc=";
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Nitpick, but we try to avoid larger `with ...;` scopes like this
