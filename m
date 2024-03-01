From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rbedrock: fix build
Date: Fri, 01 Mar 2024 23:49:26 +0000
Message-ID: <292337.r1912277311@nixpkgs.nixlore.dev>
In-Reply-To: <292337@nixpkgs.nixlore.dev>
References: <292337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292337#pullrequestreview-1912277311
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it works, although couldn't test the actual game
```r
> create_world(LevelName = "My World", RandomSeed = 10)
Success: Minecraft world created at '~/.local/share/mcpelauncher/games/com.mojang/minecraftWorlds/UAx81RUnWX'.
```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
