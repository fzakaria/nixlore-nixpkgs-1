From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archimede: init at 0.0.2
Date: Mon, 25 Nov 2024 20:16:25 +0000
Message-ID: <355257.rc1857292287@nixpkgs.nixlore.dev>
In-Reply-To: <355257.patch.aee73ac48858@nixpkgs.nixlore.dev>
References: <355257@nixpkgs.nixlore.dev> <355257.patch.aee73ac48858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355257#discussion_r1857292287
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archimede/package.nix b/pkgs/by-name/ar/archimede/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/gennaro-tedesco/archimede";
> +    description = "Unobtrusive directory information fetcher ";
> +    license = lib.licenses.asl20;
> +    mainProgram = "archimede";
> +    maintainers = [ lib.maintainers.anugrahn1 ];
> +  };
> +

```suggestion
```
