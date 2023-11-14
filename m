From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubo: state-related "cannot connect to the api" error
Date: Tue, 14 Nov 2023 00:25:22 +0000
Message-ID: <265048.c1809345536@nixpkgs.nixlore.dev>
In-Reply-To: <265048@nixpkgs.nixlore.dev>
References: <265048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265048#issuecomment-1809345536
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alciono  I did something like:

```bash
$ sudo systemctl stop ipfs
$ sudo rsync /var/lib/ipfs/ ~/ipfs.backup/ -aP
$ sudo rm -rf /var/lib/ipfs/
$ sudo systemctl start ipfs
```

If you should have further questions, I recommend that you write in [https://matrix.to/#/#nix:nixos.org](https://matrix.to/#/%23nix%3Anixos.org?via=someonex.net&via=matrix.org&via=tchncs.de&via=snug.si). Also feel free ping me there! If you find a way to reproduce the failure again though, please do follow up in the current issue. Thank you!
