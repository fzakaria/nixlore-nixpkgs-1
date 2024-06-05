From: "mrbaguettovic" <mrbaguettovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 05 Jun 2024 17:52:05 +0000
Message-ID: <279789.c2150629314@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2150629314
X-GitHub-Login: mrbaguettovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone check if `CONFIG_FW_LOADER=y` resolves the issue (without revert of [1ed5df1](https://github.com/NixOS/nixpkgs/commit/1ed5df1e703135d2d6814a761ce67e6e8073af30))?

Worked for me, thank you! Took 1 hour to compile but worth it.
