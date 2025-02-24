From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loco: 0.2.9 -> 0.14.0
Date: Mon, 24 Feb 2025 21:17:34 +0000
Message-ID: <384851.rc1968430525@nixpkgs.nixlore.dev>
In-Reply-To: <384851.patch.00dd43044c03@nixpkgs.nixlore.dev>
References: <384851@nixpkgs.nixlore.dev> <384851.patch.00dd43044c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384851#discussion_r1968430525
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -894,6 +894,7 @@ mapAliases {
>  
>    lobster-two = throw "'lobster-two' has been renamed to/replaced by 'google-fonts'"; # Converted to throw 2024-10-17
>    loc = throw "'loc' has been removed due to lack of upstream maintenance. Consider 'tokei' as an alternative."; # Added 2025-01-25
> +  loco-cli = throw "'loco-cli' has been renamed to loco"; # Added 2025-02-24

```suggestion
  loco-cli = loco # Added 2025-02-24
```
