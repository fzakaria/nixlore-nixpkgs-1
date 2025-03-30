From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport 24.11] jetbrains.plugins: update
Date: Sun, 30 Mar 2025 20:29:01 +0000
Message-ID: <393659.c2764732113@nixpkgs.nixlore.dev>
In-Reply-To: <393659@nixpkgs.nixlore.dev>
References: <393659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393659#issuecomment-2764732113
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not super sure if you want to include the other PR you mentioned?

I'm still waiting on some feedback from other people (https://github.com/NixOS/nixpkgs/pull/389208#issuecomment-2762870650 and in #394070. Sadly I haven't got around to test this myself.

If this PR as it is right now helps things in the release and backporting the next PR does not worsen things, I would add it. This would however also take some days from my side. If there are other reports of this fixing issues, then please go ahead and merge.

I will try to backport further but with increased manual testing (and perhaps even more automated tests reading https://github.com/NixOS/nixpkgs/issues/394070#issuecomment-2764714659 which I would very welcome).
