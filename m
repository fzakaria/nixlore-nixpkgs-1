From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian does not work with Electron 25 with `NIXOS_OZONE_WL`
Date: Thu, 28 Dec 2023 17:40:19 +0000
Message-ID: <263764.c1871371955@nixpkgs.nixlore.dev>
In-Reply-To: <263764@nixpkgs.nixlore.dev>
References: <263764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263764#issuecomment-1871371955
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the Electron 25 crashes that affected VSCode, I posted this elsewhere:
> I'm increasingly confident Electron 27 (used by VSCode Insiders) fixed the crashes *I* was observing, and I was even able to use my reproducer automation (KWin Window Rules to force maximization states without manually interacting with an app) to make stable VSCode (on Electron 25) not crash.
>
> For both versions of VSCode I was able to get working again, I can confirm fractional scaling support (crisp pixel-perfect font rendering only when a window is fully contained within one monitor, that becomes slightly fuzzy while transiting between monitors).
And I also tested closing/opening windows, and all of that with `window.titleBarStyle` set to both `"native"` and `"custom"` (I normally use `"custom"` but for my crashes I never saw it make a difference).
>
> I wrote up all the details in a much longer comment on the Electron issue: https://github.com/electron/electron/issues/39449#issuecomment-1871357712

That workaround seems to also work for Obsidian (on Electron 25), but at this point it seems inevitable that we'll get Obsidian based on Electron 27, so this feels too little too late on my part.
