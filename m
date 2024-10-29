From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: 21.1.13 -> 21.1.14
Date: Tue, 29 Oct 2024 21:29:56 +0000
Message-ID: <352191.c2445366013@nixpkgs.nixlore.dev>
In-Reply-To: <352191@nixpkgs.nixlore.dev>
References: <352191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352191#issuecomment-2445366013
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, but make sure it's backportable.

It's probably not. staging-24.05 has not had any backports for xorg stuff since July, including xwayland.

See
https://github.com/NixOS/nixpkgs/commits/staging-24.05/pkgs/servers/x11/xorg
https://github.com/NixOS/nixpkgs/commits/staging/pkgs/servers/x11/xorg
