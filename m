From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-resolved: add `Dns` option to allow users to use `DoT`.
Date: Sun, 08 Dec 2024 16:48:58 +0000
Message-ID: <362613.c2526215203@nixpkgs.nixlore.dev>
In-Reply-To: <362613@nixpkgs.nixlore.dev>
References: <362613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362613#issuecomment-2526215203
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually we already have `networking.nameservers` which is used to set `DNS` key, why not just use it instead?

Because of the weird format it has, maybe it works, maybe it doesnt, should have actually give a bit more concentration on this pr `9.9.9.9#dns.quad9.net`
