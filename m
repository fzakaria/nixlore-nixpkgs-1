From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.bladeRF: init at 0-unstable-2023-11-20
Date: Wed, 06 Nov 2024 19:42:09 +0000
Message-ID: <345249.rc1831614793@nixpkgs.nixlore.dev>
In-Reply-To: <345249.patch.27d0dee29843@nixpkgs.nixlore.dev>
References: <345249@nixpkgs.nixlore.dev> <345249.patch.27d0dee29843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345249#discussion_r1831614793
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/bladeRF/default.nix b/pkgs/development/gnuradio-modules/bladeRF/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ];
> +
> +  meta = with lib; {
> +    description = "GNU Radio source and sink blocks for bladeRF devices";
> +    homepage = "https://github.com/Nuand/gr-bladeRF";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ wucke13 ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "GNU Radio source and sink blocks for bladeRF devices";
    homepage = "https://github.com/Nuand/gr-bladeRF";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ wucke13 ];
    platforms = lib.platforms.linux;
```
