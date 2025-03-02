From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grenedalf: init at 0.6.2
Date: Sun, 02 Mar 2025 15:06:32 +0000
Message-ID: <366618.rc1976649187@nixpkgs.nixlore.dev>
In-Reply-To: <366618.patch.261feca650f1@nixpkgs.nixlore.dev>
References: <366618@nixpkgs.nixlore.dev> <366618.patch.261feca650f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366618#discussion_r1976649187
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grenedalf/package.nix b/pkgs/by-name/gr/grenedalf/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ../bin/grenedalf $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lczech/grenedalf";
> +    description = "A collection of commands for working with population genetic data";

```suggestion
    description = "Collection of commands for working with population genetic data";
```
