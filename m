From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom quits immediately with `INTERPRETER PANIC - Unable to load font`
Date: Sun, 15 Sep 2024 10:57:51 +0000
Message-ID: <341200.c2351534919@nixpkgs.nixlore.dev>
In-Reply-To: <341200@nixpkgs.nixlore.dev>
References: <341200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341200#issuecomment-2351534919
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yeah it does sort of work in plasma X11 session:
```console
via ❄  impure (shell)
~ ❯ zoom

INTERPRETER PANIC - Unable to find game directory '/nix/store/l55iylapsvkkjjx82xprc9q48w6dx7lh-zoom-1.1.5/share/zoom/games' (PC = #0)


via ❄  impure (shell) 
~ ❯ zoom ~/Downloads/404-Life_not_found.zblorb

via ❄  impure (shell) 
~ ❯
```

it complains when started without game, but given a path it starts fine.

meanwhile on wayland:
```console
via ❄  impure (shell)
~ ❯ zoom

INTERPRETER PANIC - Unable to load font -*-helvetica-medium-r-*-*-14-*-*-*-*-*-*-* or fall back to 8x13 (PC = #0)


via ❄  impure (shell) 
~ ❯ zoom ~/Downloads/404-Life_not_found.zblorb

INTERPRETER PANIC - Unable to load font -*-helvetica-medium-r-*-*-14-*-*-*-*-*-*-* or fall back to 8x13 (PC = #ffffffff)


via ❄  impure (shell) 
~ ❯
```
