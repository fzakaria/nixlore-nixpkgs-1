From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sat, 27 Jan 2024 00:48:19 +0000
Message-ID: <284135.c1912878427@nixpkgs.nixlore.dev>
In-Reply-To: <284135@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#issuecomment-1912878427
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we could even make the prefix configurable with `nixos` as the default value, to keep things flexible.

I didn't look in detail at this PR yet, but both options (configurable or not) sound good to me and will allow us to keep memtest at the bottom.
