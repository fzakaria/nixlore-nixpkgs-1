From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: 2.10.0 -> 2.14.2
Date: Sat, 21 Sep 2024 08:38:00 +0000
Message-ID: <343225.rc1769511105@nixpkgs.nixlore.dev>
In-Reply-To: <343225.patch.bf310f7fcb6b@nixpkgs.nixlore.dev>
References: <343225@nixpkgs.nixlore.dev> <343225.patch.bf310f7fcb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343225#discussion_r1769511105
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -61,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "The Astro language server";
>      homepage = "https://github.com/withastro/language-tools";
> +    changelog = "https://github.com/withastro/language-tools/blob/main/packages/language-server/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/withastro/language-tools/blob/@astrojs/language-server@${finalAttrs.version}/packages/language-server/CHANGELOG.md";
```
