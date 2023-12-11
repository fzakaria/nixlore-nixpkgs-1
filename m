From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-zfs-exporter: Add version label to _build_info
Date: Mon, 11 Dec 2023 14:43:54 +0000
Message-ID: <273316.c1850219903@nixpkgs.nixlore.dev>
In-Reply-To: <273316@nixpkgs.nixlore.dev>
References: <273316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273316#issuecomment-1850219903
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a `1861` instances of `buildGoModule` in nixpkgs and of those only 70 in the `prometheus/` directory.

Much easier to just do it on a per-package basis: https://sources.debian.org/src/prometheus-node-exporter/1.7.0-1/debian/rules/#L17-L23
