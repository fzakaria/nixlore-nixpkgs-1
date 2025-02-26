From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmuxPlugins.catppuccin: resulting derivation is older version than version specified in nixpkgs-unstable
Date: Wed, 26 Feb 2025 09:00:10 +0000
Message-ID: <385119.c2684335580@nixpkgs.nixlore.dev>
In-Reply-To: <385119@nixpkgs.nixlore.dev>
References: <385119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385119#issuecomment-2684335580
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is solved? I can't seem to repro with any current versions of `nixpkgs`?

```
nix build -L github:NixOS/nixpkgs/master#tmuxPlugins.catppuccin
nix build -L github:NixOS/nixpkgs/nixpkgs-unstable#tmuxPlugins.catppuccin
nix build -L github:NixOS/nixpkgs/nixos-unstable#tmuxPlugins.catppuccin
```
