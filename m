From: "nyukuru" <nyukuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Fri, 23 May 2025 16:26:18 +0000
Message-ID: <387511.c2905029875@nixpkgs.nixlore.dev>
In-Reply-To: <387511@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#issuecomment-2905029875
X-GitHub-Login: nyukuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > `dunstctl reload` now exists: [dunst-project/dunst#1350](https://github.com/dunst-project/dunst/pull/1350) it is broken on wayland, but fixed with this now merged PR: [dunst-project/dunst#1458](https://github.com/dunst-project/dunst/pull/1458)
> 
> Should probably use that over killing it.

This module introduces dunst as a user service of which nix does not manage reloading; the home manager module is the one that kills it when rebuilding
