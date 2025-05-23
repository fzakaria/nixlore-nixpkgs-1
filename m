From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Fri, 23 May 2025 11:58:12 +0000
Message-ID: <387511.c2904189605@nixpkgs.nixlore.dev>
In-Reply-To: <387511@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#issuecomment-2904189605
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dunst-project/dunst#make-parameters
(Can't link the exact subheading, it's "Notes on default of XDG_CONFIG_DIRS", the first one after the list)

TLDR: Dunst is already aware of XDG_CONFIG_DIRS, and NixOS already includes `/etc/xdg` in there, so no need to tweak the build flags
