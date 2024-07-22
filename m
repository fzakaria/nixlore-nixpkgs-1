From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 22 Jul 2024 17:41:16 +0000
Message-ID: <272380.c2243484506@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2243484506
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke evaluation of nixpkgs for Nix 2.3.18.

```
syntax error, unexpected '.', at /nix/store/mbq17diwa38x96apmjp8maap2qf1yk01-source/pkgs/games/shattered-pixel-dungeon/generic.nix:56:54
```

I made a fix in PR #329212.
