From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayugram-desktop: add kaeeraa, s0me1newithhand7s to maintainers
Date: Mon, 24 Feb 2025 20:58:38 +0000
Message-ID: <384864.rc1968409705@nixpkgs.nixlore.dev>
In-Reply-To: <384864.patch.d5a896024c90@nixpkgs.nixlore.dev>
References: <384864@nixpkgs.nixlore.dev> <384864.patch.d5a896024c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384864#discussion_r1968409705
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
> @@ -31,7 +31,7 @@ telegram-desktop.override {
>          '';
>          homepage = "https://github.com/AyuGram/AyuGramDesktop";
>          changelog = "https://github.com/AyuGram/AyuGramDesktop/releases/tag/v${finalAttrs.version}";
> -        maintainers = with lib.maintainers; [ ];
> +        maintainers = with lib.maintainers; [ kaeeraa s0me1newithhand7s ];

should be:
```Nix
  maintainers = with lib.maintainers; [ 
    kaeeraa 
    s0me1newithhand7s 
  ];
```
as far as i remember
