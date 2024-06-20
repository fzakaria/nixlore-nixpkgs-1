From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-desktop-portal
Date: Thu, 20 Jun 2024 23:52:12 +0000
Message-ID: <321135.c2181741255@nixpkgs.nixlore.dev>
In-Reply-To: <321135@nixpkgs.nixlore.dev>
References: <321135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321135#issuecomment-2181741255
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I am unable to reproduce locally.
> 
> There was an upstream fix for some tests [flatpak/xdg-desktop-portal@740e375](https://github.com/flatpak/xdg-desktop-portal/commit/740e3754829677e549e3bbae519a4726e6ca2e43) in but then I would expect Hydra to fail on the other portals test mentioned in [flatpak/xdg-desktop-portal#1278](https://github.com/flatpak/xdg-desktop-portal/issues/1278).
> 
> If someone is able to reproduce, could you please extract `/build/source/build/meson-logs/testlog.txt` from the build directory?

I can't reproduce, hydra also can't reproduce now.
I'll close issue.
