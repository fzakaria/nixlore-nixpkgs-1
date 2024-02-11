From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colord: 1.4.6 -> 1.4.7
Date: Sun, 11 Feb 2024 17:26:56 +0000
Message-ID: <283184.c1937816069@nixpkgs.nixlore.dev>
In-Reply-To: <283184@nixpkgs.nixlore.dev>
References: <283184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283184#issuecomment-1937816069
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report! Given that the service was specifying that directory for quite a while in https://github.com/NixOS/nixpkgs/blob/3f8ecdfda510112379f79f222d17e8f54a361a61/nixos/modules/services/x11/colord.nix#L33 I suspect the change is in generic systemd unit generation or systemd update itself.

Probably related to private home directory.

I'll try to reproduce and bisect.
