From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.102 -> 1.11.103
Date: Thu, 12 Jun 2025 01:51:21 +0000
Message-ID: <415625.c2964734219@nixpkgs.nixlore.dev>
In-Reply-To: <415625@nixpkgs.nixlore.dev>
References: <415625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415625#issuecomment-2964734219
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor 

> Since you are the one who added Darwin to meta platforms @mio-19, could you take a look if you can fix it?

Actually Darwin was already in meta platforms before the pr. The pr only added Darwin to meta.platforms for non darwin platforms.
Before the pr the output of `nix eval .#element-desktop.meta.platforms` already contains darwin when running on darwin but only contains linux when running on linux. see https://github.com/NixOS/nixpkgs/pull/412304#issuecomment-2952497351
