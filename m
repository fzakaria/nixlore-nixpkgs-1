From: "ReLoneR1" <ReLoneR1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: mouse capture issue in World of Warcraft
Date: Tue, 15 Oct 2024 11:41:45 +0000
Message-ID: <333806.c2413668420@nixpkgs.nixlore.dev>
In-Reply-To: <333806@nixpkgs.nixlore.dev>
References: <333806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333806#issuecomment-2413668420
X-GitHub-Login: ReLoneR1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i added a battle.net (~/.Games/battle.net) which was installed by my flatpak-lutris - to the lutris from your branch with the help of this comment [lutris forum](https://forums.lutris.net/t/importing-and-running-already-installed-game-files/20270/3)

In the lutris console there are no warnings about jansson
In Game - the mouse-look bug is fixed :) 

proof its running natively and not from flatpak:

your branch:
```
lutris-wrapper: battle.net-lutrisfix
Started initial process 5745 from /home/reloner/.local/share/lutris/runners/wine/wine-ge-8-26-x86_64/bin/wine /home/reloner/.Games/battlenet/drive_c/Program Files (x86)/Battle.net/Battle.net Launcher.exe
```

flatpak:
```
Started initial process 43 from gamemoderun /home/reloner/.var/app/net.lutris.Lutris/data/lutris/runners/wine/wine-ge-8-26-x86_64/bin/wine /home/reloner/.Games/battlenet/drive_c/Program Files (x86)/Battle.net/Battle.net Launcher.exe
```
