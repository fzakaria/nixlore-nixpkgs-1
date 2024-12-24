From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Tue, 24 Dec 2024 17:50:33 +0000
Message-ID: <367972.c2561320361@nixpkgs.nixlore.dev>
In-Reply-To: <367972@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#issuecomment-2561320361
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be really cool if someone could help test this.

1) clone my repo
```bash
git clone -b amneziaVPN-init git@github.com:sund3RRR/nixpkgs.git --depth 1
```
2) enable amneziaVPN program in your `configuration.nix`
```nix
programs.amnezia-vpn.enable = true;
```
3) rebuild from local nixpkgs
```bash
sudo nixos-rebuild -I nixpkgs=/absolute/path/to/your/nixpkgs test
```
