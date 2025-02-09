From: "einetuer" <einetuer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Sun, 09 Feb 2025 20:54:45 +0000
Message-ID: <362210.c2646593425@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2646593425
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that might be the difference. I've rebased you commits onto a more recent nixpkgs, to avoid breaking my (rather unstable) system. I'm now on `systemd 257.2`, sorry for not mentioning that. While playing with `--private-users` myself, I've encountered the exact same issue on a different machine with `257.2` as well...
