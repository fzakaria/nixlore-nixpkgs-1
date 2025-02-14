From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "devenv: disable telemetry by default"
Date: Fri, 14 Feb 2025 14:17:59 +0000
Message-ID: <381981.c2659452371@nixpkgs.nixlore.dev>
In-Reply-To: <381981@nixpkgs.nixlore.dev>
References: <381981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381981#issuecomment-2659452371
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that it's alright to have telemetry by default. 
Many apps in nixpkgs do it anyways, and not that we are some sort of security-oriented distro.
There were several cases when packages were modified or retracted on request of an author.

But apparently, when an author of an open-source tool wants to have telemetry enabled by default in a package he maintains, it's some sort of a crime.

I do not understand this nonsensical  :-1:  spam by community on Domen. 
If you don't like `devenv` — just go ahead, create `devenv-notrack` packaging, and maintain it, or something.

Or better off, create an issue in devenv repo, giving Domen insight on how everybody hates AI and doesn't want their data collected. (I think it is only collected when you use AI features..?)

Or try pitching for a checkbox "Do not track in console" on NixOS installation (As Firefox did) (And devenv supports https://consoledonottrack.com/).
