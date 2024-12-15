From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limo: add hicolor-icon-theme
Date: Sun, 15 Dec 2024 19:45:02 +0000
Message-ID: <365411.c2544027337@nixpkgs.nixlore.dev>
In-Reply-To: <365411@nixpkgs.nixlore.dev>
References: <365411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365411#issuecomment-2544027337
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this, but this PR doesn't seem to make any difference in my testing.

As a Qt app, I don't think it uses GNOME's hicolor anyway? All the icons that are working seem to be from the breeze icon theme.

I believe the missing icons are mostly custom ones that should be bundled with the app?

---

> Can someone test?



When you're making these kinda changes, you should be able to build/run locally using the normal `nix-build`, `nix build`, and `nix run` commands.

E.g.
```
export NIXPKGS_ALLOW_UNFREE=1

nix-build -A limo

./result/bin/limo

```
