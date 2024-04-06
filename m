From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sat, 06 Apr 2024 13:22:22 +0000
Message-ID: <300402.c2041081032@nixpkgs.nixlore.dev>
In-Reply-To: <300402@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#issuecomment-2041081032
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got sound in the menu now, but not in game (the "track playing" still says "classic DF title theme" but nothing plays).

Also, exiting the game results in

```
double free or corruption (out)
Aborted (core dumped)
```

(with the `pkgs.dwarf-fortress` derivation)
