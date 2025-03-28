From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrock: init at 1.1.2
Date: Fri, 28 Mar 2025 01:14:08 +0000
Message-ID: <393275.c2759926130@nixpkgs.nixlore.dev>
In-Reply-To: <393275@nixpkgs.nixlore.dev>
References: <393275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393275#issuecomment-2759926130
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A really nice tool, good to have! 🥳
> 
> How is it with udev rules? The AUR package installs them: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=xrock
> 
> no idea what the mechanism would be in Nix though

Will add udev rules in a dedicated pull request. They are not strictly required and the tool works with root as expected.
