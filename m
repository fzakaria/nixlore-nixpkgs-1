From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Ansel] Missing entry in gnome app launcher
Date: Fri, 12 Jul 2024 23:48:35 +0000
Message-ID: <326676.c2226538875@nixpkgs.nixlore.dev>
In-Reply-To: <326676@nixpkgs.nixlore.dev>
References: <326676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326676#issuecomment-2226538875
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know anything about gnome, but there's definitely a desktop file in the correct spot:

```
$ ls $(nix build nixpkgs#ansel --print-out-paths --no-link)/share/applications
photos.ansel.app.desktop

$ ls $(nix build github:nixos/nixpkgs/nixos-24.05#ansel --print-out-paths --no-link)/share/applications
photos.ansel.app.desktop
```

also, `r-ryantm` is a bot, FYI

Probably try rebooting or something.
