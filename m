From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rifiuti: init at 20040505_1
Date: Thu, 25 Apr 2024 05:44:27 +0000
Message-ID: <289762.rc1578900287@nixpkgs.nixlore.dev>
In-Reply-To: <289762.patch.b4d35e2746f8@nixpkgs.nixlore.dev>
References: <289762@nixpkgs.nixlore.dev> <289762.patch.b4d35e2746f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289762#discussion_r1578900287
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rifiuti/package.nix b/pkgs/by-name/ri/rifiuti/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp bin/rifiuti $out/bin

```suggestion
    install -D bin/rifiuti $out/bin/rifiuti
```
