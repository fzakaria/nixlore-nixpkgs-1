From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mangareader: 2.1.0 -> 2.2.1, port to qt6
Date: Fri, 31 May 2024 15:32:46 +0000
Message-ID: <315933.rc1622598210@nixpkgs.nixlore.dev>
In-Reply-To: <315933.patch.727cac162f87@nixpkgs.nixlore.dev>
References: <315933@nixpkgs.nixlore.dev> <315933.patch.727cac162f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315933#discussion_r1622598210
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangareader/package.nix b/pkgs/by-name/ma/mangareader/package.nix
> @@ -1,54 +1,50 @@
> [...]
>      homepage = "https://github.com/g-fb/mangareader";
>      changelog = "https://github.com/g-fb/mangareader/releases/tag/${src.rev}";
> -    platforms = platforms.linux;
> -    license = with licenses; [ gpl3Plus cc-by-nc-sa-40 ];
> -    maintainers = with maintainers; [ zendo ];
> +    mainProgram = "mangareader";
> +    platforms = lib.platforms.linux;
> +    license = with lib.licenses; [ gpl3Plus cc-by-nc-sa-40 ];

```suggestion
    license = with lib.licenses; [ gpl3Plus cc-by-sa-40 ];
```

Where's that cc-by-nc-sa-40?
