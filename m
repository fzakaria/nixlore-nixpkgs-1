From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Sat, 07 Sep 2024 18:26:30 +0000
Message-ID: <311394.c2336399009@nixpkgs.nixlore.dev>
In-Reply-To: <311394@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#issuecomment-2336399009
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the fixes for different services. I will make separate PRs for these.

You won't be able to build a NixOS system with shellcheck for services enabled until we also merge fixes for some of those.
