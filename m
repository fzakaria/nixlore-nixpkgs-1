From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak cannot find system fonts
Date: Sat, 18 Apr 2026 22:44:42 +0000
Message-ID: <345517.c4274704480@nixpkgs.nixlore.dev>
In-Reply-To: <345517@nixpkgs.nixlore.dev>
References: <345517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345517#issuecomment-4274704480
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Had a similar issue with Flatpak GTK apps rendering all text as tofu after a recent nixos-unstable update. It was resolved by deleting `~/.var/app/<app>/cache/fontconfig` for the affected apps.

Thanks! `rm -fr ~/.var/app/*/cache/fontconfig` solved [the problem](https://github.com/flathub/com.heroicgameslauncher.hgl/issues/277) for me.

https://github.com/NixOS/nixpkgs/issues/423694 might be a related issue.
