From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vegastrike: init at 0.8.0
Date: Fri, 26 Jul 2024 13:33:18 +0000
Message-ID: <285802.rc1693069702@nixpkgs.nixlore.dev>
In-Reply-To: <285802.patch.b055dbb09887@nixpkgs.nixlore.dev>
References: <285802@nixpkgs.nixlore.dev> <285802.patch.b055dbb09887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285802#discussion_r1693069702
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vegastrike/package.nix b/pkgs/by-name/ve/vegastrike/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    description = "A Space Flight Simulator that allows a player to explore, trade, and fight in the vast open space";
> +    longDescription = ''
> +      Vega Strike is a Space Flight Simulator that allows a player to explore, trade, and fight in the vast open space. You start in an old beat up cargo ship, with endless possibilities in front of you and just enough cash to scrape together a life. Yet danger lurks in the space beyond.
> +    '';
> +    homepage = "https://www.vega-strike.org";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ TheBrainScrambler ];
> +    platforms = platforms.linux;

```suggestion
    platforms = vegastrike-utcs-data.meta.platforms;
```
