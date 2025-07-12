From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: implement auto-restart & rework dependencies of postgresql.target
Date: Sat, 12 Jul 2025 15:42:20 +0000
Message-ID: <424625.c3065706107@nixpkgs.nixlore.dev>
In-Reply-To: <424625@nixpkgs.nixlore.dev>
References: <424625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424625#issuecomment-3065706107
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to settle on an approach

What exactly would you like to have feedback on regarding the approach?

I think there's two things in here and I think they should be separated in two commits:
- the fix regarding `bindsTo`
- the timings wrt auto restart

The first seems like it has no downsides, at least you didn't mention any. Are there?

There's arguably a lot more to bikeshed about the timings, but I didn't think about these - and don't think that I have a strong opinion on them either.

Everything you described seems sensible - but could you clarify what exactly *changes* with this PR, despite the obvious bug fix?
