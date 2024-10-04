From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldwarden: 0.3.3 -> 0.3.4
Date: Fri, 04 Oct 2024 15:20:23 +0000
Message-ID: <346378.rc1787877854@nixpkgs.nixlore.dev>
In-Reply-To: <346378.patch.e99da90a522e@nixpkgs.nixlore.dev>
References: <346378@nixpkgs.nixlore.dev> <346378.patch.e99da90a522e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346378#discussion_r1787877854
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldwarden/package.nix b/pkgs/by-name/go/goldwarden/package.nix
> @@ -92,7 +92,7 @@ buildGoModule rec {
>      description = "Feature-packed Bitwarden compatible desktop integration";
>      homepage = "https://github.com/quexten/goldwarden";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ arthsmn ];
> +    maintainers = with maintainers; [ arthsmn justanotherariel];

```suggestion
    maintainers = with maintainers; [ arthsmn justanotherariel ];
```
