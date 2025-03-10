From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zitadel: 2.58.3 -> 2.71.1
Date: Mon, 10 Mar 2025 17:01:53 +0000
Message-ID: <388353.c2711259135@nixpkgs.nixlore.dev>
In-Reply-To: <388353@nixpkgs.nixlore.dev>
References: <388353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388353#issuecomment-2711259135
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the update! The changes LGTM, I'll also try running this on my infrastructure.

My 24.11 infra already runs it, it works fine for me, but more tests are always better of course ^^
In that vein, any merit in backporting this to 24.11?
I did upgrade it on a test machine and it did seem fine.

> Would you be willing to take over those packages? Sadly I think I'll be slowly moving away from zitadel for the stuff I host and I'd hate to leave it without a maintainer :/

**TL;DR**: I'm thinking about moving away too, and largely threw this PR in here because I was testing out the software and saw it being like 20 minor versions behind.

I am likewise looking for alternatives currently, and although I'm not the only user in my immediate bubble I'm the only Nix user as of now, so if I move away (and several other implementations, both in- and outside of nixpkgs, do look attractive currently) I'd be maintaining a package that I'm not using, much like you're describing the current situation.

For the time being I'd be fine with being an *additional* maintainer though (which I generally prefer because it means one can throw a PR at the other maintainer and get a second opinion and vice versa).
