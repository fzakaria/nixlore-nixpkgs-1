From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pie-cli: init at 2.0.1
Date: Wed, 05 Jun 2024 18:14:57 +0000
Message-ID: <317484.rc1628215364@nixpkgs.nixlore.dev>
In-Reply-To: <317484.patch.afd7a4fc7d6b@nixpkgs.nixlore.dev>
References: <317484@nixpkgs.nixlore.dev> <317484.patch.afd7a4fc7d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317484#discussion_r1628215364
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pie-cli/package.nix b/pkgs/by-name/pi/pie-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildPhase = "cc -o pie pie_cli/pie.c -lm";
> +  installPhase = "install -Dm 755 pie $out/bin/pie";
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ sigmanificient ];
> +    homepage = "https://github.com/Falconerd/pie";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

```suggestion
    homepage = "https://github.com/Falconerd/pie";
    maintainers = with lib.maintainers; [ sigmanificient ];
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
```

Add a short `description`.
