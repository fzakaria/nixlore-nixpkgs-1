From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: logs confusing errors in chrooted environment
Date: Wed, 05 Nov 2025 14:55:15 +0000
Message-ID: <331729.c3491683263@nixpkgs.nixlore.dev>
In-Reply-To: <331729@nixpkgs.nixlore.dev>
References: <331729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331729#issuecomment-3491683263
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild-ng` logs those errors in `logger.debug` by default (and debug log is not showed unless `--debug` is passed).

https://github.com/NixOS/nixpkgs/blob/63184feb96b44c6153c2741a852b81ca84c5159b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py#L663-L673

So I will close this issue.
