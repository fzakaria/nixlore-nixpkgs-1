From: "bugsbugsbux" <bugsbugsbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgbm should be impure
Date: Sat, 17 Jan 2026 15:02:12 +0000
Message-ID: <269419.c3763974241@nixpkgs.nixlore.dev>
In-Reply-To: <269419@nixpkgs.nixlore.dev>
References: <269419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269419#issuecomment-3763974241
X-GitHub-Login: bugsbugsbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, i have a problem with quickemu continuously eating my host's memory until everything crashes. apparently (<https://github.com/quickemu-project/quickemu/issues/1724>) this is fixed in mesa 25.2.2, but quickemu depends on qemu-10.1.2 which only depends on mesa-libgbm-25.1.0

could you help me resolve this? since nothing directly depends on mesa, i guess this must be the issue. btw, i run from nixos-25.11
