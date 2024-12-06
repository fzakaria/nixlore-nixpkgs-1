From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beeper: 3.109.1 -> 3.110.1
Date: Fri, 06 Dec 2024 01:58:11 +0000
Message-ID: <361944.c2521919969@nixpkgs.nixlore.dev>
In-Reply-To: <361944@nixpkgs.nixlore.dev>
References: <361944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361944#issuecomment-2521919969
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cool! I'll be looking into it tomorrow or on the weekend.

Sounds good, let me know if you have any questions. Happy to help!

> I didn't know you had something like this. I'm having issues finding things that nipkgs/nix/NixOS has/does as (imho) there are multiple docs and it's hard to find some stuff because of that.
>
>(For example I was struggling to make a Gtk package work as I had to se t some env variable to all the typelib paths, then I found wrapGAppsHook and the only place I could find it was some person's github page).

I get it haha, the way I learned these update scripts even existed was another user added it to package I maintained. Docs are.. rough 😅

>I tried to figure out whether I could get a direct link from the download page but I was unsuccessful so that's why I used this. I also checked if web.archive. org existed in the repo just to be sure it could be OK.

Yes, you're correct that there are cases where sources in the repo are linked from web.archive.org. However, in this case, it's not necessary because we were able to locate a pinned download link—although it was admittedly quite difficult to discover, so I’m grateful [someone found it](https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1656884024) & I forgot but a developer from Beeper also mentioned we can update the source link to follow [this structure](https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1730304937). If you are up to it, that would be a great addition.

That said, using web.archive.org is often a valid fallback when a stable, pinned download link isn’t available. You were absolutely on the right track.
