From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] martian-grotesk: init at 1.0.0
Date: Sun, 22 Jun 2025 01:58:37 +0000
Message-ID: <418853.rc2160199956@nixpkgs.nixlore.dev>
In-Reply-To: <418853.patch.ada3b47b1641@nixpkgs.nixlore.dev>
References: <418853@nixpkgs.nixlore.dev> <418853.patch.ada3b47b1641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418853#discussion_r2160199956
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/martian-grotesk/package.nix b/pkgs/by-name/ma/martian-grotesk/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontBuild = true;
> +  doCheck = false;
> +  dontFixup = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 -t $out/share/fonts/opentype/ ./otf/*.otf


```suggestion
    install -Dm644 -t $out/share/fonts/opentype/ ./fonts/otf/*.otf
```
