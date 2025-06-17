From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bink-player: init at 2025.05
Date: Tue, 17 Jun 2025 19:16:09 +0000
Message-ID: <417387.rc2153004916@nixpkgs.nixlore.dev>
In-Reply-To: <417387.patch.a476a98b1221@nixpkgs.nixlore.dev>
References: <417387@nixpkgs.nixlore.dev> <417387.patch.a476a98b1221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417387#discussion_r2153004916
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bink-player/package.nix b/pkgs/by-name/bi/bink-player/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Play videos in the Bink format";
> +    homepage = "https://www.radgametools.com/bnkmain.htm";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = with licenses; [ unfree ];
> +    mainProgram = "bink-player";
> +    maintainers = with maintainers; [ nilathedragon ];

```suggestion
    maintainers = with lib.maintainers; [ nilathedragon ];
```
