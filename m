From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Mon, 19 May 2025 02:48:03 +0000
Message-ID: <408461.rc2094751955@nixpkgs.nixlore.dev>
In-Reply-To: <408461.r2849258599@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev> <408461.r2849258599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#discussion_r2094751955
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r y-cruncher\ v${version}-static/* $out/bin/
> +    chmod +x $out/bin/y-cruncher
> +  '';
> +
> +  meta = with lib; {
> +    description = "A multi-threaded program that can compute Pi and other constants to billions of digits";

```suggestion
    description = "Compute Pi and other constants to billions of digits";
```
