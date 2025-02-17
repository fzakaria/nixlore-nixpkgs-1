From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/config/nix-channel.nix: doesn't create /nix/var/nix/profiles/per-user/root/channels
Date: Mon, 17 Feb 2025 17:17:24 +0000
Message-ID: <382714.c2663707597@nixpkgs.nixlore.dev>
In-Reply-To: <382714@nixpkgs.nixlore.dev>
References: <382714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382714#issuecomment-2663707597
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I use unstable but process should be the same except https url

```
[kcynk@77a5a1:~]$ sudo nix-channel --list 
nixos https://nixos.org/channels/nixos-unstable

[kcynk@77a5a1:~]$ nix-channel --list 

[kcynk@77a5a1:~]$ 

```

```
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos
sudo nix-channel --update
```
