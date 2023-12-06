From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: setting configFile doesn't work
Date: Wed, 06 Dec 2023 20:30:20 +0000
Message-ID: <272532.c1843642556@nixpkgs.nixlore.dev>
In-Reply-To: <272532@nixpkgs.nixlore.dev>
References: <272532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272532#issuecomment-1843642556
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this in combination with https://github.com/NixOS/nixpkgs/commit/1f0ac736b48dbeaed1b3da975d13246b4d3a886c introduced the breaking change, since we now always pass `/etc/caddy/caddy_config` as the `--config` arg, but expect a basename of `Caddyfile` to enable the `caddyfile` adapter.
