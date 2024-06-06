From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Thu, 06 Jun 2024 21:01:29 +0000
Message-ID: <283874.c2153402053@nixpkgs.nixlore.dev>
In-Reply-To: <283874@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#issuecomment-2153402053
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR I'd like to back out my custom branding and attempts to disable auto-update and just let the app work the way Mullvad Browser intends on MacOS

---

@felschr I've been using some other MacOS applications that have been packaged in nixpkgs -- for example, Spotify. These apps do not have any custom branding and don't disable the developer's auto-update mechanism (which, in most cases, ends up placing apps in the `/Applications` folder).

I propose I back out my changes to try to add custom branding and disable auto-updates and just let Mullvad Browser's defaults work. I think this would be worth it in order to package mullvad-browser in nixpkgs -- even though, auto-updates would result in the app not exclusively being managed by nixpkgs.

Would love to get thoughts on this?
