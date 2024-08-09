From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vapoursynth-{eedi3,nnedi3cl,nnedi3,znedi3}: init
Date: Fri, 09 Aug 2024 18:20:07 +0000
Message-ID: <332285.rc1711949864@nixpkgs.nixlore.dev>
In-Reply-To: <332285.patch.78b5722e3e3b@nixpkgs.nixlore.dev>
References: <332285@nixpkgs.nixlore.dev> <332285.patch.78b5722e3e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332285#discussion_r1711949864
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-nnedi3/package.nix b/pkgs/by-name/va/vapoursynth-nnedi3/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    description = "Filter for VapourSynth";
> +    homepage = "https://github.com/dubhater/vapoursynth-nnedi3";
> +    license = with lib.licenses; [ gpl2Plus ];
> +    maintainers = with lib.maintainers; [ snaki ];
> +    platforms = with lib.platforms; [
> +      x86_64
> +      aarch64
> +    ];

```suggestion
    platforms = with lib.platforms; x86_64 ++ aarch64;
```
