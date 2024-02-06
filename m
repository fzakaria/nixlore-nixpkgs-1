From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web: how to customize config.json?
Date: Tue, 06 Feb 2024 05:39:34 +0000
Message-ID: <286503.c1928821450@nixpkgs.nixlore.dev>
In-Reply-To: <286503@nixpkgs.nixlore.dev>
References: <286503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286503#issuecomment-1928821450
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `webdir` is given to jellyfin with a wrapper [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/jellyfin/default.nix#L50), moving `webdir` out of the store seems like a messy move.
Is there something wrong with overriding the `jellyfin-web` package to change that file?
