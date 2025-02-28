From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: 0.4.19.1 -> 0.4.20, asset fixes and overall cleanup
Date: Fri, 28 Feb 2025 23:23:33 +0000
Message-ID: <385785.c2691709333@nixpkgs.nixlore.dev>
In-Reply-To: <385785@nixpkgs.nixlore.dev>
References: <385785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385785#issuecomment-2691709333
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm open to an alternative approach, but LGTM at this point.
> 
> Another way I've found is clicking the OpenRCT2 logo on the title screen; it'll open up a window for the changelog/contributors/other doc information.
> 
> I have been killing my `~/.config/OpenRCT2` while iterating on this package, so that's probably why everything has seemed peachy to me.

It all looks great to me:
1. Music on startup
2. Changelog on startup when `last_run_version` set to something other than `0.4.20`
3. No Changelog on startup when `last_run_version` set to `0.4.20`
4. Changelog when I click logo -> Changelog
5. Connected to a 0.4.20 server
6. Loaded a save

Good stuff. Appreciate all your effort. Let me know if there's anything else I can do to help.
