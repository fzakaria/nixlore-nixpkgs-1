From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydra-check: 2.0.1 -> 2.0.3
Date: Mon, 03 Feb 2025 12:37:49 +0000
Message-ID: <378570.rc1939309661@nixpkgs.nixlore.dev>
In-Reply-To: <378570.patch.41ada88aeb28@nixpkgs.nixlore.dev>
References: <378570@nixpkgs.nixlore.dev> <378570.patch.41ada88aeb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378570#discussion_r1939309661
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
> @@ -6,20 +6,21 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-QdCXToHNymOdlTyQjk9eo7LTznGKB+3pIOgjjaGoTXg=";
> +    tag = "v${version}";
> +    hash = "sha256-h8bs6oe8zkzEDCoC9F6IzTaTkNf4eAAjt663V0qn73I=";
>    };
>  
> -  cargoHash = "sha256-iqFUMok36G1qSUbfY7WD6etY0dtfro3F7mLoOELzxbs=";
> +  cargoHash = "sha256-AUIm8OLN+BgEtlYCFQkozEwkp0Iwfkj+l5ttSAoCz60=";

Ah I just realized, maybe we should `useFetchCargoVendor`?
```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-aV4URx9bGAOLWRh/kFDU67GiXk7RdCqfahG+fZPfdUo=";
```

I hope I get the hash right this time :crying_cat_face: Of course this is non-blocking! Builds fine either way, approved. Thank you very much!
