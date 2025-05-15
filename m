From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] scalar: init at 0.1.188
Date: Thu, 15 May 2025 11:33:17 +0000
Message-ID: <404242.rc2090963783@nixpkgs.nixlore.dev>
In-Reply-To: <404242.patch.2043e9516d1a@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev> <404242.patch.2043e9516d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242#discussion_r2090963783
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = {
> +    description = "Modern Rest API Client, Beautiful API References, and 1st-Class OpenAPI/Swagger Support";
> +    homepage = "https://scalar.com";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "scalar";
> +    maintainers = with lib.maintainers; [ redyf ];

```suggestion
    maintainers = with lib.maintainers; [ redyf ];
    sourceProvenance = with lib.sourceTypes; [ binaryByteCode ];
```
