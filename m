From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicksand: init at 2.0-unstable-2021-01-15
Date: Tue, 17 Oct 2023 22:59:05 +0000
Message-ID: <261518.rc1362903064@nixpkgs.nixlore.dev>
In-Reply-To: <261518.patch.c470e6c89783@nixpkgs.nixlore.dev>
References: <261518@nixpkgs.nixlore.dev> <261518.patch.c470e6c89783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261518#discussion_r1362903064
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quicksand/package.nix b/pkgs/by-name/qu/quicksand/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      Quicksand is a sans serif typeface designed by Andrew Paglinawan
> +      in 2008 using geometric shapes as it's core foundation. It is
> +      designed for display purposes but legible enough to use in small
> +      sizes as well. Quicksand Family is available in three styles
> +      which are Light, Regular and Bold including true italics for each weight.
> +    '';
> +    license = with lib.licenses; [ ofl ];
> +    maintainers = with lib.maintainers; [ hubble ];

```suggestion
    maintainers = with lib.maintainers; [ hubble ];
    platforms = lib.platforms.all;
```
