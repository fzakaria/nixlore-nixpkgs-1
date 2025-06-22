From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efivar
Date: Sun, 22 Jun 2025 14:00:18 +0000
Message-ID: <388309.c2994231070@nixpkgs.nixlore.dev>
In-Reply-To: <388309@nixpkgs.nixlore.dev>
References: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309#issuecomment-2994231070
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One option that you still have for sure is starting with 22.11 iso and then upgrading to 24.11. For KDE Plasma 5  you need to patch out fwupd from kinfocenter as I said above. [I posted that as a patch if you want.](https://github.com/sg2002/nixos-i686/blob/24.11/patches/0001-kinfocenter-remove-fwupd-dependency.patch)
