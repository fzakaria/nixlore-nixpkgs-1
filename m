From: "mrmagic223325" <mrmagic223325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: opening file '/nix/store/....': No such file or directory` on nix store commands
Date: Thu, 25 Jul 2024 17:21:59 +0000
Message-ID: <329604.c2251025862@nixpkgs.nixlore.dev>
In-Reply-To: <329604@nixpkgs.nixlore.dev>
References: <329604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329604#issuecomment-2251025862
X-GitHub-Login: mrmagic223325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest running `sudo nix-store --verify --repair --check-contents` as the repair command (exactly as is).

I tried the command you suggested. I now get a new error:
```
error: executing SQLite statement 'delete from ValidPaths where path = '/nix/store/vlkzz3c0ihb0y78c9hvhdpqbi763y4bp-electron-30.0.3.drv';': constraint failed, FOREIGN KEY constraint failed (in '/nix/var/nix/db/db.sqlite')
```

> For help/questions you can get more help on discourse.nixos.org, would probably get more attention than asking here IMO.

I think I'll just reinstall my entire system at this point. Seems like my nix store isn't doing good at all.
