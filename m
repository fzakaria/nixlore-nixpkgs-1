From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoof-dpi: init at 0.10.4
Date: Sat, 03 Aug 2024 12:54:05 +0000
Message-ID: <331972.rc1702753334@nixpkgs.nixlore.dev>
In-Reply-To: <331972.patch.b0dddd994ce5@nixpkgs.nixlore.dev>
References: <331972@nixpkgs.nixlore.dev> <331972.patch.b0dddd994ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331972#discussion_r1702753334
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoof-dpi/package.nix b/pkgs/by-name/sp/spoof-dpi/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-w"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple and fast anti-censorship tool written in Go";
> +    homepage = "https://github.com/xvzc/SpoofDPI";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ Ligthiago ];

```suggestion
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ Ligthiago ];
```
