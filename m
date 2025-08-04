From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: winetricks GUI does not open
Date: Mon, 04 Aug 2025 20:23:16 +0000
Message-ID: <423767.c3152246045@nixpkgs.nixlore.dev>
In-Reply-To: <423767@nixpkgs.nixlore.dev>
References: <423767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423767#issuecomment-3152246045
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somewhat fixed by [#428815](https://github.com/NixOS/nixpkgs/pull/428815) (I'm assuming). Now the opposite happens; with umu disabled, winetricks GUI doesn't show. I see winetricks can't find `cabextract`. Is the expectation to add it to Steam's `extraPkgs`?

Running Wine without umu isn't really supported by upstream (Heroic) anymore.  Since it's working with umu for you now, I think we can close this.
