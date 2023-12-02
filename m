From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomnatong: init at 5.07
Date: Sat, 02 Dec 2023 09:07:57 +0000
Message-ID: <269224.rc1412767433@nixpkgs.nixlore.dev>
In-Reply-To: <269224.patch.08d0d50a4abd@nixpkgs.nixlore.dev>
References: <269224@nixpkgs.nixlore.dev> <269224.patch.08d0d50a4abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269224#discussion_r1412767433
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      hash = "sha256-ojOh6sewZpcGqc8Kg+zeiu0g42MAnLYq1F1BWaFwc2s=";
> +    })
> +    (fetchurl {
> +      url = "https://github.com/nomfoundation/font/releases/download/v${finalAttrs.version}/nomnatong-regular.ttf";
> +      hash = "sha256-SCBYZ/A+NllhD+uMtr6WmM/vRbGkejiDxMCHhoaFhp8=";
> +    })
> +    (fetchurl {
> +      url = "https://github.com/nomfoundation/font/releases/download/v${finalAttrs.version}/nomnatonglight.ttf";

Maybe?
```suggestion
      name = "nomnatong-light.ttf"
      url = "https://github.com/nomfoundatio
      n/font/releases/download/v${finalAttrs.version}/nomnatonglight.ttf";
```

I'm not sure if this font file _should_ have a `-` in the name or not...
