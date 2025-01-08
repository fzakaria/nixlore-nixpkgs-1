From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Wed, 08 Jan 2025 08:49:53 +0000
Message-ID: <355116.rc1906806507@nixpkgs.nixlore.dev>
In-Reply-To: <355116.patch.1338049e989e@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.patch.1338049e989e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1906806507
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slicer3d/package.nix b/pkgs/by-name/sl/slicer3d/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  desktopItems = [
> +    desktopItem
> +  ];
> +
> +  meta = {
> +    description = "Multi-platform, free open source software for visualization and image computing";
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    mainProgram = "Slicer";

```suggestion
    mainProgram = "SlicerApp-real";
```
`$out/bin/$mainProgram` must exist.
