From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nom: init at 2.0.2
Date: Mon, 13 Nov 2023 18:24:11 +0000
Message-ID: <266742.rc1391507207@nixpkgs.nixlore.dev>
In-Reply-To: <266742.patch.230acf2b6630@nixpkgs.nixlore.dev>
References: <266742@nixpkgs.nixlore.dev> <266742.patch.230acf2b6630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266742#discussion_r1391507207
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nom/package.nix b/pkgs/by-name/no/nom/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorHash = "sha256-fP6yxfIQoVaBC9hYcrCyo3YP3ntEVDbDTwKMO9TdyDI=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/guyfedwards/nom";
> +    description = "RSS reader for the terminal";
> +    platforms = platforms.linux ++ platforms.darwin;
> +    license = licenses.gpl3;
> +    maintainers = [ nadir-ishiguro ];

```suggestion
    maintainers = with maintainers; [ nadir-ishiguro ];
```
Please build the package locally first, since this didn't build still
