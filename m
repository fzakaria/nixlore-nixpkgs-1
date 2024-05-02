From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eww 0.6.0 string truncation problems?
Date: Thu, 02 May 2024 18:28:48 +0000
Message-ID: <308473.c2091231968@nixpkgs.nixlore.dev>
In-Reply-To: <308473@nixpkgs.nixlore.dev>
References: <308473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308473#issuecomment-2091231968
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current package for eww is [still at the previous release, 0.5.0](https://search.nixos.org/packages?channel=unstable&show=eww&from=0&size=50&sort=relevance&type=packages&query=eww). How did you install 0.6.0 from nixpkgs?

I got it installed today from unstable when upgrading my system:

```console
sudo nix-channel --list
nixos https://nixos.org/channels/nixos-23.11
nixpkgs-unstable https://nixos.org/channels/nixpkgs-unstable
```
But, as you say, if I look for it into unstable (https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=eww) it shows version 0.5.0...I can't understand very well this...I'm relatively new to nixos.

> As for the outdated 0.5.0 version in nixpkgs, there are three maintainers for eww in nixpkgs so it probably will be updated shortly, perhaps fetching a commit with the solution to the string truncation problem you describe.

Ok, I'll wait then. Thanks for your interest in this.
