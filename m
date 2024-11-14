From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Thu, 14 Nov 2024 02:40:13 +0000
Message-ID: <355116.rc1841484605@nixpkgs.nixlore.dev>
In-Reply-To: <355116.r2434928440@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.r2434928440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1841484605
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

I guess it should only be x86-64-linux since the tarball won't work on aarch64?
