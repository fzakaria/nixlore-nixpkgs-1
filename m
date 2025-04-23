From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: should not try to autoupdate
Date: Wed, 23 Apr 2025 12:51:34 +0000
Message-ID: <401086.c2824198784@nixpkgs.nixlore.dev>
In-Reply-To: <401086@nixpkgs.nixlore.dev>
References: <401086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401086#issuecomment-2824198784
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program is already launched with the `--no-update` flag:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/be/beeper/package.nix#L39
