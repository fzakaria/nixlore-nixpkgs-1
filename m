From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelle: init at 1.1.0
Date: Mon, 15 Apr 2024 20:03:36 +0000
Message-ID: <304353.rc1566364595@nixpkgs.nixlore.dev>
In-Reply-To: <304353.patch.6e1ec9985c6e@nixpkgs.nixlore.dev>
References: <304353@nixpkgs.nixlore.dev> <304353.patch.6e1ec9985c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304353#discussion_r1566364595
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelle/package.nix b/pkgs/by-name/la/labelle/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/labelle-org/labelle/releases/tag/v${version}";
> +    description = "Print labels with LabelManager PnP from Dymo";
> +    homepage = "https://github.com/labelle-org/labelle";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ fabianrig ];

```suggestion
    maintainers = with lib.maintainers; [ fabianrig ];
    mainProgram = "labelle";
```
