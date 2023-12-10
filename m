From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Sun, 10 Dec 2023 10:42:18 +0000
Message-ID: <272610.c1848925881@nixpkgs.nixlore.dev>
In-Reply-To: <272610@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#issuecomment-1848925881
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's just easiest to replicate what the nix-daemon service does, see here:

https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/system/nix-daemon.nix#L72-L136
and
https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/system/nix-daemon.nix#L197-L199

Also be aware, that they dropped the Nice option over there for some reason. 
https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/doc/manual/release-notes/rl-2111.section.md?plain=1#L416
