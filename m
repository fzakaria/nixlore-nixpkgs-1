From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geist-mono: init at 1.1.0
Date: Fri, 29 Dec 2023 22:27:23 +0000
Message-ID: <277161.rc1438432096@nixpkgs.nixlore.dev>
In-Reply-To: <277161.patch.c63b463a5247@nixpkgs.nixlore.dev>
References: <277161@nixpkgs.nixlore.dev> <277161.patch.c63b463a5247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277161#discussion_r1438432096
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geist-mono/package.nix b/pkgs/by-name/ge/geist-mono/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    install -Dm644 *.otf -t $out/share/fonts/opentype
> +    popd
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Geist truly represents the coding and design spirit within Vercel's creative community.";

The package name and dot should not be part of the description. 

Here I've suggested an alternative.
```suggestion
    description = "A monospaced font by Vercel's creative community";
```
