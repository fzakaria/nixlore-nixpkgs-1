From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: 0.13.1 -> 0.14.2
Date: Fri, 30 Aug 2024 16:41:57 +0000
Message-ID: <336721.c2321940858@nixpkgs.nixlore.dev>
In-Reply-To: <336721@nixpkgs.nixlore.dev>
References: <336721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336721#issuecomment-2321940858
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank both of you for your in-depth replies, I am trying to keep it short as my whole goal is to avoid discussions like these and get them into linter or ci checks where possible and rules into writing where necessary.

I always agreed that this can be squashed on merge. I personally find it easier during reviews if each logical change is in a separate commit, what matters IMO is the merged history.

> I think one of the general ideas is that all commits should build. 

I understand that's an idea some of us hold but afaik that is neither true for present-day nixpkgs nor is it - technically - in the contribution guidelines (or is it? I'd love to learn :)).

Personally I think it's important that each commit that is evaluated by hydra builds, not necessarily each commit. But if we need a rule for that (I think we do) we should either make it more easy to find or start an RFC about and ideally some tooling around it. 

And while we are at the topic of RFCs: I believe https://github.com/NixOS/nixpkgs/pull/336200 comes up with a good definition of nitpicking and this thread might be at least close to match :)
