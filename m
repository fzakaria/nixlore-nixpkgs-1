From: "frisodubach" <frisodubach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Thu, 25 Jul 2024 13:05:58 +0000
Message-ID: <326678.c2250276028@nixpkgs.nixlore.dev>
In-Reply-To: <326678@nixpkgs.nixlore.dev>
References: <326678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326678#issuecomment-2250276028
X-GitHub-Login: frisodubach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Various previously available variants of the gtk theme disappeared with this PR. As indicated by @D3vil0p3r, this could be due to upstream changes. For my system only Light & Dark variants remain.
> 
> How are you building the package? In this PR all the variants offered by the upstream have been added.

I'm only installing it like this:
```nix
  environment.systemPackages = with pkgs; [
    gruvbox-gtk-theme
  ];
```
Then checking with `themechanger` I can only see light and dark variants of the theme.
