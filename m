From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura: Doesn't open pdf files.
Date: Fri, 16 May 2025 17:20:14 +0000
Message-ID: <406988.c2887288867@nixpkgs.nixlore.dev>
In-Reply-To: <406988@nixpkgs.nixlore.dev>
References: <406988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406988#issuecomment-2887288867
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to see anything that would prevent zathura from being installed properly and I'm still unable to reproduce this issue on my end. Sorry about that, at least I'd recommend updating your nixos channel and rebuilding:

```shellsession
sudo nix-channel --update
sudo nixos-rebuild switch --upgrade
```
