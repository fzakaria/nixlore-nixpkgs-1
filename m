From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] new python package spectra: init at 0.0.11
Date: Fri, 22 Nov 2024 10:08:40 +0000
Message-ID: <347979.rc1853669116@nixpkgs.nixlore.dev>
In-Reply-To: <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
References: <347979@nixpkgs.nixlore.dev> <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347979#discussion_r1853669116
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      * Brightening/darkening colors
> +      * Saturating/desaturating colors
> +      * Conversion to/from multiple color spaces
> +
> +      Spectra is built on colormath and grapefruit. Spectra is enormously inspired by chroma.js and d3's scales.
> +    '';
> +    homepage = "https://github.com/jsvine/spectra";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

```suggestion
```
