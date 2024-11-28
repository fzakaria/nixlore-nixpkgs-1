From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Thu, 28 Nov 2024 07:12:10 +0000
Message-ID: <354543.c2505405340@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2505405340
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current `master` I see this is not reverted.

If you happen to be building your system configuration against Nixpkgs branch `nixos-unstable-small`, or against branch `master` then yes, it may be that you would need to accommodate to the new attributes, and they won't appear on that online index, because that index should be updated against branch `nixos-unstable`. If you want to see what fonts are available now and you can't wait for it to reach `nixos-unstable` branch, you can use:

```
nix search github:nixos/nixpkgs/master nerd-fonts
```
