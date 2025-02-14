From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "devenv: disable telemetry by default"
Date: Fri, 14 Feb 2025 14:32:25 +0000
Message-ID: <381981.c2659488958@nixpkgs.nixlore.dev>
In-Reply-To: <381981@nixpkgs.nixlore.dev>
References: <381981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381981#issuecomment-2659488958
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that it's alright to have telemetry by default.

That’s your personal preference, which is fine, but it’s not the point of discussion here.

> Many apps in nixpkgs do it anyways, and not that we are some sort of security-oriented distro. There were several cases when packages were modified or retracted on request of an author.

If some packages are doing it, then that’s a mistake that should be addressed, not a justification to allow more of it.
 
> But apparently, when an author of an open-source tool wants to have telemetry enabled by default in a package he maintains, it's some sort of a crime.

No one is calling it a crime, but you. We’re all human, and mistakes happen. Most of us here are trying to find a reasonable solution. Let’s avoid misrepresenting each other's arguments.
 
> I do not understand this nonsensical 👎 spam by community on Domen. If you don't like `devenv` — just go ahead, create `devenv-notrack` packaging, and maintain it, or something. 
> Or better off, create an issue in devenv repo, giving Domen insight on how everybody hates AI and doesn't want their data collected. (I think it is only collected when you use AI features..?)

Again, this isn’t about AI or data collection in general. The concern is about telemetry being enabled by default. Personally, I don’t have strong opinions on what `devenv` does or not. What matters to me is that users should have a choice when using `nixpkgs`.

> Or try pitching for a checkbox "Do not track in console" on NixOS installation (As Firefox did) (And devenv supports https://consoledonottrack.com/).

That sounds like a reasonable potential solution. Maybe that’s something we could explore in the future.
