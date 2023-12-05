From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-color-emoji: 2.038 -> 2.042
Date: Tue, 05 Dec 2023 05:04:26 +0000
Message-ID: <272187.rc1414884186@nixpkgs.nixlore.dev>
In-Reply-To: <272187.patch.2d34921214a8@nixpkgs.nixlore.dev>
References: <272187@nixpkgs.nixlore.dev> <272187.patch.2d34921214a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272187#discussion_r1414884186
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -178,7 +178,7 @@ rec {
>          owner = "googlefonts";
>          repo = "noto-emoji";
>          rev = "v${version}";
> -        sha256 = "1rgmcc6nqq805iqr8kvxxlk5cf50q714xaxk3ld6rjrd69kb8ix9";
> +        sha256 = "sha256-otJQMXrBIPrxD1vCdgcrZ2h1a9XAMbqEBFumjz1XJ54=";

```suggestion
        hash = "sha256-otJQMXrBIPrxD1vCdgcrZ2h1a9XAMbqEBFumjz1XJ54=";
```
