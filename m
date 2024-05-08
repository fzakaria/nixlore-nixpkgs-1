From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Wed, 08 May 2024 12:46:59 +0000
Message-ID: <309100.rc1593973693@nixpkgs.nixlore.dev>
In-Reply-To: <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1593973693
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  meta = {
> +    description = "The Astro language server";
> +    homepage = "https://github.com/withastro/language-tools";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pyrox0 ];
> +    mainProgram = "astro-ls";
> +    platforms = with lib.platforms; linux ++ darwin;

nit:

```suggestion
    platforms = lib.platforms.unix;
```
