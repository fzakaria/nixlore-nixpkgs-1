From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent, fetchipfs: default to unfree
Date: Fri, 01 Dec 2023 02:49:16 +0000
Message-ID: <271210.c1835369349@nixpkgs.nixlore.dev>
In-Reply-To: <271210@nixpkgs.nixlore.dev>
References: <271210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271210#issuecomment-1835369349
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would agree with @MatthewCroughan here.
The torrent protocol itself is commonly used for everything from Linux ISOs to warez.
`fetchTorrent` strikes me as a great way to pin Linux ISOs in expressions for longevity.

We also have to be careful about using `fetchurl` not to fetch proprietary non-distributable assets in nixpkgs.
