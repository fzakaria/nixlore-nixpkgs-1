From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gnome: add missing nautilus dependency
Date: Fri, 05 Dec 2025 03:35:14 +0000
Message-ID: <360101.c3615169616@nixpkgs.nixlore.dev>
In-Reply-To: <360101@nixpkgs.nixlore.dev>
References: <360101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360101#issuecomment-3615169616
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When this is merged, should #461501 be reverted?

I believe https://github.com/NixOS/nixpkgs/pull/461501 is the better approach for Niri users using `programs.niri` module.

Considering that it seems only GNOME and Niri use `xdg-desktop-portal-gnome` by default, leaving these "implicit" dependencies for late binding in NixOS modules is probably fine. I don't see a strong need to merge this right now.
