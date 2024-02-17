From: "LunaTheFoxgirl" <LunaTheFoxgirl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sat, 17 Feb 2024 16:19:08 +0000
Message-ID: <288841.c1950247467@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1950247467
X-GitHub-Login: LunaTheFoxgirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The author claims to have a trademark on "inochi2d" in at least the context of 2D character rigging software. Even if that trademark was not enforceable in our context, they have explicitly wished for us to not use official branding in any way and we should honour it, regardless of trademarks.
> 
> Yes, trade marks extend to package names (see i.e. Debian's Iceweasel (Firefox)); it must be changed. No mentions of of "inochi" except for the source repo (unavoidable and not part of the package's public interface) and perhaps a mention in the description that this is an unbranded unofficial version of inochi.
> 
> Eventhough it'd technically still violate the trademark, the authors might also be fine with something along the lines of `inochi-session-unofficial` because their primary concern appears to be their reputation. You'll have to discuss that with them directly and we'll need written verifiable consent from them in that case.
> 
> Other than that, the diff looks pretty good to me. I can't test this though.

Given than the branding is turned off and config.d links are changed so that bug reports go to this repo then I'm satisfied.
Appending `-unofficial` to the name would be appreciated, but is not strictly required. Inochi Creator will let the user know through the titlebar, and in future updates a dialog box that the build does not get official support by the Inochi2D development team.
