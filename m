From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biglybt: init at 3.5.0.0
Date: Sat, 20 Apr 2024 16:54:16 +0000
Message-ID: <287104.rc1573340507@nixpkgs.nixlore.dev>
In-Reply-To: <287104.patch.ff8eddacb161@nixpkgs.nixlore.dev>
References: <287104@nixpkgs.nixlore.dev> <287104.patch.ff8eddacb161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287104#discussion_r1573340507
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biglybt/package.nix b/pkgs/by-name/bi/biglybt/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    description = "A BitTorrent client based on the Azureus that supports I2P darknet for privacy";
> +    downloadPage = "https://github.com/BiglySoftware/BiglyBT";
> +    homepage = "https://www.biglybt.com/";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.unix;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "biglybt";
> +    maintainers = with maintainers; [ raspher ];

```suggestion
    maintainers = with lib.maintainers; [ raspher ];
```
