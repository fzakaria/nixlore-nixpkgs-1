From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libitl: init at 0.1.8
Date: Sun, 26 May 2024 08:47:48 +0000
Message-ID: <314794.rc1615133933@nixpkgs.nixlore.dev>
In-Reply-To: <314794.patch.ce3258ddf557@nixpkgs.nixlore.dev>
References: <314794@nixpkgs.nixlore.dev> <314794.patch.ce3258ddf557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314794#discussion_r1615133933
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libitl/package.nix b/pkgs/by-name/li/libitl/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    ln -s $out/lib/libitl.so.0 $out/lib/libitl.so
> +    cp libitl.a $out/lib
> +    cp $src/hijri/hijri.h $out/include/itl
> +    cp $src/prayertime/prayer.h $out/include/itl
> +  '';
> +
> +  meta = with lib; {
> +    description = "Islamic Tools and Libraries";

```suggestion
    description = "Islamic Tools and Libraries (ITL)";
    longDescription = ''
      The Islamic Tools and Libraries (ITL) project provides 
      a fully featured library for performing common Islamic calculations.
    '';
```
