From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: systemd service hardening
Date: Mon, 05 Feb 2024 10:24:59 +0000
Message-ID: <285833.c1926658937@nixpkgs.nixlore.dev>
In-Reply-To: <285833@nixpkgs.nixlore.dev>
References: <285833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285833#issuecomment-1926658937
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not using the upstream service file, anyway?

The upstream [did not][1] have a systemd file when this module was [introduced][2] into Nixpkgs.

Switching to using the upstream service file is better.

BTW, I find an error in the upstream service files: `Wants=network-online.target` should be removed.

[1]: https://github.com/mumble-voip/mumble/commit/57396fac2fb3de559e06b67ab1dc914f77bb2bab
[2]: https://github.com/NixOS/nixpkgs/commit/f61110d65d8324e621feb2c25e081f125000a3ce
