From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luna-base: init at 1.0.0
Date: Tue, 10 Dec 2024 10:47:05 +0000
Message-ID: <360984.rc1877859065@nixpkgs.nixlore.dev>
In-Reply-To: <360984.patch.9a4e56a6bd01@nixpkgs.nixlore.dev>
References: <360984@nixpkgs.nixlore.dev> <360984.patch.9a4e56a6bd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360984#discussion_r1877859065
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luna-base/package.nix b/pkgs/by-name/lu/luna-base/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 luna "$out/bin/luna"
> +    install -Dm755 destrat "$out/bin/destrat"
> +    install -Dm755 behead "$out/bin/behead"
> +    install -Dm755 tocol "$out/bin/tocol"

```suggestion
    install -Dm755 luna destrat behead tocol -t $out/bin
```
