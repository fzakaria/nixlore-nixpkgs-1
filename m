From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yandex-music
Date: Fri, 25 Apr 2025 20:37:11 +0000
Message-ID: <401199.c2831385943@nixpkgs.nixlore.dev>
In-Reply-To: <401199@nixpkgs.nixlore.dev>
References: <401199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401199#issuecomment-2831385943
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was ostensibly caused by stale/broken flake.lock

`nix flake update` didn't resolve the issue

Deleting `rm -f /etc/nixos/flake.lock` and regenerating the lock via `nixos-rebuild` made the package build without error.
