From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid channels added to root channels list
Date: Sat, 02 Dec 2023 13:32:22 +0000
Message-ID: <264602.c1837149935@nixpkgs.nixlore.dev>
In-Reply-To: <264602@nixpkgs.nixlore.dev>
References: <264602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264602#issuecomment-1837149935
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had this showing up again on my system, I'm not exactly sure why as I'm on unstable and been using this change for a while now.

To get my system running again I simply ran

```bash
sudo cat ~root/.nix-channels
sudo rm ~root/.nix-channels
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos
sudo nix-channel --update
```
