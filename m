From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.yt6801: init at 1.0.29
Date: Fri, 22 Nov 2024 09:30:31 +0000
Message-ID: <349513.rc1853605584@nixpkgs.nixlore.dev>
In-Reply-To: <349513.patch.89f4126ef6c6@nixpkgs.nixlore.dev>
References: <349513@nixpkgs.nixlore.dev> <349513.patch.89f4126ef6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349513#discussion_r1853605584
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://www.motor-comm.com/product/ethernet-control-chip";
> +    description = "YT6801 Gigabit PCIe Ethernet controller chip";
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [ indexyz ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
```
