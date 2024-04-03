From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: re-add tetrio-plus, now from source
Date: Wed, 03 Apr 2024 20:20:38 +0000
Message-ID: <301169.rc1550403850@nixpkgs.nixlore.dev>
In-Reply-To: <301169.patch.3e9e7d092f59@nixpkgs.nixlore.dev>
References: <301169@nixpkgs.nixlore.dev> <301169.patch.3e9e7d092f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301169#discussion_r1550403850
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix b/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix
> @@ -0,0 +1,155 @@
> [...]
> +    mkdir -p $out
> +    asar pack out $out/app.asar
> +
> +    runHook postinstall
> +  '';
> +
> +  meta = {
> +    description = "Tetrio customization tool suite";

```suggestion
    description = "TETR.IO customization tool suite";
```
