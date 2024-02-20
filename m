From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor icu and init 74.2
Date: Tue, 20 Feb 2024 20:42:36 +0000
Message-ID: <289814.c1955047123@nixpkgs.nixlore.dev>
In-Reply-To: <289814@nixpkgs.nixlore.dev>
References: <289814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289814#issuecomment-1955047123
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll reply to your previous comments here, @7c6f434c, after that—if your onboard with it—let's continue the conversation on the replacement PR #290266.

To answer your initial question "Why staging?" I had assumed that ICU being such an essential package there will be a lot of rebuilds. Is this something I could check upfront locally prior to creating a PR? If yes, how?

Thanks for the context, that's very helpful. Now I understand what you meant with zero-rebuild. Usually I build locally, but with the changes being on staging the rebuild took too long for the patience I had.

With the additional context and especially the verified zero-rebuild: No, I do not see a reason not to retarget to the `master` branch and have done so in #290266.

As you see from my comment above and this PR being close, something went wrong while rebasing the branches. Hopefully this doesn't disrupt too many peoples day… The 🌙 icon seems to sugggest that have not been pinged, but would have should this PR have been re-ready'd (thanks for the tip! :100:).
