From: "deepanchal" <deepanchal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Tue, 28 Jan 2025 17:24:02 +0000
Message-ID: <375376.c2619628224@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2619628224
X-GitHub-Login: deepanchal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit looks related to this issue:

https://github.com/NixOS/nixpkgs/commit/9f2a4d0f8efd23fb6aa5e4ba586c8580324e5b1e

I can't bump my system bc of this issue. I am using https://github.com/NixOS/nixpkgs/commit/b1c5cd3e794cdf89daa5e4f0086274a416a1cded for now till this issue gets fixed in main. I am not sure if something is wrong with my config that's causing this issue
