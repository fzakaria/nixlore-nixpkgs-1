From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bio-gappa: init at 0.8.4
Date: Thu, 14 Nov 2024 17:57:09 +0000
Message-ID: <295944.rc1842666997@nixpkgs.nixlore.dev>
In-Reply-To: <295944.patch.8199516be8d5@nixpkgs.nixlore.dev>
References: <295944@nixpkgs.nixlore.dev> <295944.patch.8199516be8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295944#discussion_r1842666997
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bio-gappa/package.nix b/pkgs/by-name/bi/bio-gappa/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm755 ../bin/gappa $out/bin/gappa
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lczech/gappa";
> +    description = "A toolkit for analyzing and visualizing phylogenetic (placement) data";

```suggestion
    description = "Toolkit for analyzing and visualizing phylogenetic (placement) data";
```
