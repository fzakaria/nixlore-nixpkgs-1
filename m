From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Thu, 14 Nov 2024 02:51:24 +0000
Message-ID: <355116.rc1841491581@nixpkgs.nixlore.dev>
In-Reply-To: <355116.r2434928440@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.r2434928440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1841491581
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/slicer3d/default.nix b/pkgs/applications/science/biology/slicer3d/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Multi-platform, free open source software for visualization and image computing.";
> +    sourceProvenance = sourceTypes.binaryNativeCode;
> +    mainProgram = "Slicer3D";
> +    homepage = "https://www.slicer.org";
> +    license = licenses.bsd1;
> +    platforms = lib.platforms.linux;

nit: also seems there is a changelog for minor releases (though missing some such as 5.4, but has 5.6, 5.2, 5.0) at

```
https://discourse.slicer.org/t/slicer-${lib.versions.major ...}-${lib.versions.minor ...}-summary-highlights-and-changelog
```
you might consider adding
