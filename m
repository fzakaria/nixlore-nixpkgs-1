From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] daktilo: init at 0.5.0
Date: Sat, 28 Oct 2023 13:17:17 +0000
Message-ID: <263962.rc1375253504@nixpkgs.nixlore.dev>
In-Reply-To: <263962.patch.419c865d5b3a@nixpkgs.nixlore.dev>
References: <263962@nixpkgs.nixlore.dev> <263962.patch.419c865d5b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263962#discussion_r1375253504
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/daktilo/default.nix b/pkgs/tools/misc/daktilo/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pkgs.pkg-config
> +  ];
> +
> +  buildInputs = with pkgs; [
> +    alsa-lib
> +    xorg.libX11
> +    xorg.libXi
> +    xorg.libXtst

Please add these as inputs up at the top as well

```suggestion
  buildInputs = [
    alsa-lib
    xorg.libX11
    xorg.libXi
    xorg.libXtst
```
