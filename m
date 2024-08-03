From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.diagrams-as-code: init at 0.0.4
Date: Sat, 03 Aug 2024 15:55:24 +0000
Message-ID: <332017.rc1702811614@nixpkgs.nixlore.dev>
In-Reply-To: <332017.r2217087823@nixpkgs.nixlore.dev>
References: <332017@nixpkgs.nixlore.dev> <332017.r2217087823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332017#discussion_r1702811614
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams-as-code/default.nix b/pkgs/development/python-modules/diagrams-as-code/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  doCheck = false; # no tests
> +
> +  meta = {
> +    description = "Declarative configurations using YAML for drawing cloud system architectures";
> +    homepage = "https://github.com/dmytrostriletskyi/diagrams-as-code";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ sigmanificient ];

```suggestion
    maintainers = with lib.maintainers; [ sigmanificient ];
    mainProgram = "diagrams-as-code";
```
https://github.com/dmytrostriletskyi/diagrams-as-code/blob/f7682bbf8cd82ea250aad6b6779fcdde4372a7d8/setup.py#L42-L46
