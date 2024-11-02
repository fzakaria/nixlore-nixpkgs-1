From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] starsector: refactor, initial modding infrastructure
Date: Sat, 02 Nov 2024 04:34:18 +0000
Message-ID: <352214.c2452856836@nixpkgs.nixlore.dev>
In-Reply-To: <352214@nixpkgs.nixlore.dev>
References: <352214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352214#issuecomment-2452856836
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a proof of concept available at [`SigmaSquadron/starsector-test`](https://github.com/SigmaSquadron/starsector-test). You can try it out with `nix run github:SigmaSquadron/starsector-test`

Some big mods that don't work:
- Nexerelin (either it or Lazylib chokes when parsing a /nix/store path)
- Console Commands, Second In Command (ditto)
- VIC (`fetchzip` chokes when unpacking it, as some paths contain Cyrillic characters)
