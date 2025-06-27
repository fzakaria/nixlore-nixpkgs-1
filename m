From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: implement --transfer-mode flag
Date: Fri, 27 Jun 2025 13:58:39 +0000
Message-ID: <404789.c3013182375@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789#issuecomment-3013182375
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell, the bastion usecase does not quite work as it tries to `ssh` to the target host from the local machine to run `nix-env -p /nix/var/nix/profiles/system --set ...`.

This should have been fixed in 3fd19ccf8ff0702de2a230fad92df9904467750f, is it still not working?
