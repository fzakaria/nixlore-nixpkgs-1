From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/redlib: format, add maintainer, add cfg.settings, use upstream systemd unit
Date: Sat, 23 Nov 2024 17:46:15 +0000
Message-ID: <345715.c2495556059@nixpkgs.nixlore.dev>
In-Reply-To: <345715@nixpkgs.nixlore.dev>
References: <345715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345715#issuecomment-2495556059
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be better to use redlib.toml instead?

I don't think that would really change anything, as the only downside, to my knowledge, of the environment variable approach is the fact, that their number is limited (but to such a degree, that it should not matter).

Besides, the nixos interface will stay the same, so we can easily change that in the future.
