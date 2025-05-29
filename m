From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 29 May 2025 13:00:48 +0000
Message-ID: <385143.c2919322292@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2919322292
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The footgun-y issues are entirely theoretical, and I have yet to see even one come to light in practice.

The big question si however, on what scale was this tested? How many different setups were involved? Are the scenarios theoretical or unrealistic?

Sorry for being pedantic here, but calling something "hypothetical" is was something I heard too often before seeing it blow up in production a few weeks later.

> @winterqt is your opinion that strong that it's worth losing @Ekleog as a contributor

While I understand what you're getting at here and I appreciate the intention, I'm not sure if this is the right signal: there are several maintainers now voicing severe concerns. I don't think it is a good strategy merge things regardless, to make people happy tbh. Especially if @roberth stated to have changed his mind (https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2908995815).

Related, personally I don't want to end up in a situation where I don't voice my concerns about patches because I have to be afraid of being deemed responsible for making them quit.

This is another symptom of missing architectural governance: while we've finally reached a point where certain subsystems have actual ownership, this is absolutely not the case for nixpkgs. There's -- to my knowledge -- no team that will be consulted when it comes to larger-scale nixpkgs changes (and this is pretty much a change in comparison to how the system behaved before), so this seems to have reached by far too few people who should've seen this in the first place.
