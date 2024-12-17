From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.18.1
Date: Tue, 17 Dec 2024 21:59:21 +0000
Message-ID: <366007.rc1889282072@nixpkgs.nixlore.dev>
In-Reply-To: <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev> <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007#discussion_r1889282072
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${libPath}:$out/opt/Foxglove Studio/" \
> +      "$out/opt/Foxglove Studio/foxglove-studio"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://app.foxglove.dev/";
> +    description = "A platform enabling robotics teams to record, process, visualize, and collaborate on multimodal robot data for accelerated development and intelligent iteration";

Style: avoid leading articles and overlong sentences (see pkgs/README.md)
```suggestion
    description = "Platform enabling robotics teams to record, process, visualize, and collaborate on multimodal robot data";
```
