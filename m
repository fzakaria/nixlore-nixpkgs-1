From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sat, 16 Nov 2024 00:18:33 +0000
Message-ID: <306767.r2439998394@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#pullrequestreview-2439998394
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So, I fear this has gone stale, and eventually someone will need to put their foot down. I maintain my approval here, as I remain unconvinced that this is a threat to Nixpkgs, regardless if courts determine upstream to be illegal or not. I see no reason for this to not be included, especially when there are so many examples of packages that *[actually redistribute proprietary software](https://github.com/NixOS/nixpkgs/blob/8a95f3f42b15c50f9e461d2d3f8fd0729c4d2e4c/pkgs/games/space-cadet-pinball/default.nix#L8) - link and all* - in Nixpkgs. If Atemu or another committer explicitly says no, then this will need to closed and turned into a flake elsewhere. If that turns out to be the case, then I'd be happy to maintain it alongside you, @PaulGrandperrin. 

But ideally this turns out to be unnecessary, and this can be included in the tree while a more permanent legal solution is developed elsewhere (RFC time, anyone?), and that solution may choose to keep the questionable packages, move them to another NixOS-managed repo, or delete them from Nixpkgs.

For now, it seems inconsiderate to not reach a conclusion on this seven-month-old PR.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
