From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: 1.11.1 -> 1.12.1
Date: Thu, 08 Aug 2024 08:35:48 +0000
Message-ID: <333147.c2275262957@nixpkgs.nixlore.dev>
In-Reply-To: <333147@nixpkgs.nixlore.dev>
References: <333147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333147#issuecomment-2275262957
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333147` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- rbw
- rofi-rbw
- rofi-rbw-wayland
- rofi-rbw-wayland.dist
- rofi-rbw-x11
- rofi-rbw-x11.dist
- rofi-rbw.dist

Couldn't test `rofi-rbw` since I don't use `rofi`, but the `rbw` executable works fine.

Some mentioned that this should be backported to 24.05, should the label be added?
