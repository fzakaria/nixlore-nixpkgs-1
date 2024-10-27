From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atproto-goat: init at 0-unstable-2024-10-08
Date: Sun, 27 Oct 2024 05:51:25 +0000
Message-ID: <351549.rc1817987828@nixpkgs.nixlore.dev>
In-Reply-To: <351549.patch.6d28cc478c0b@nixpkgs.nixlore.dev>
References: <351549@nixpkgs.nixlore.dev> <351549.patch.6d28cc478c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351549#discussion_r1817987828
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atproto-goat/package.nix b/pkgs/by-name/at/atproto-goat/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    homepage = "https://github.com/bluesky-social/indigo/blob/main/cmd/goat/README.md";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainer = with lib.maintainers; [ pyrox0 ];
> +    mainProgram = "goat";
> +    platforms = lib.platforms.all;

```suggestion
```

This is not needed as `buildGoModule` adds platforms available for golang.
