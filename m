From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Wed, 04 Dec 2024 01:52:01 +0000
Message-ID: <350737.c2515987853@nixpkgs.nixlore.dev>
In-Reply-To: <350737@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#issuecomment-2515987853
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the `prometheusConfig` option isn't `nullable`, so this doesn't work

Oops, I see that. I will submit a PR to fix it and also add tests to cover this case.
Additionally, #353950 has the same problem, which I will address in the same fix.

Thanks!
