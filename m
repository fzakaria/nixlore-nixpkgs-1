From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Tue, 28 Apr 2026 00:37:32 +0000
Message-ID: <349734.c4331483383@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-4331483383
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave up entirely on `system.autoUpgrade` and wrote my own upgrade script: https://git.sr.ht/~zackw/server-configs/tree/nix-and-guix/item/nix/services/auto-upgrade.nix

Feel free to steal, but note that it's configured by altering the `let` variables at the top of the module, not via the `config` mechanism.

If anyone knows how to accomplish the same sequence of actions with fewer invocations of `nixos-rebuild` I'd be interested to hear about it.
