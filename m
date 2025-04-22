From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] starsector: refactor, initial modding infrastructure
Date: Tue, 22 Apr 2025 23:52:08 +0000
Message-ID: <352214.c2822734139@nixpkgs.nixlore.dev>
In-Reply-To: <352214@nixpkgs.nixlore.dev>
References: <352214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352214#issuecomment-2822734139
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rafaelrc7: Thanks for the review, though I'm afraid both of us ended up wasting our time. There are plenty more issues with packaging mods than I initially expected:
- Several mods just panic due to the length of the /nix/store path.
- There is no consistent package layout for mods, which means at best we'd need a brand new fetcher that can account for the diverse formats Starsector mods come in.
- A lot of mods don't have a persistent download link.

I've left this as a draft PR to keep this initial work stored somewhere, but I no longer think it's viable to package Starsector mods as Nix packages.
