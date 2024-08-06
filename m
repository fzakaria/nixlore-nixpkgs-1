From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `finalAttrs` support
Date: Tue, 06 Aug 2024 11:22:22 +0000
Message-ID: <331398.c2271053102@nixpkgs.nixlore.dev>
In-Reply-To: <331398@nixpkgs.nixlore.dev>
References: <331398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331398#issuecomment-2271053102
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This all looks good to me. Anything I can do to help?

I think it's just the test that is incomplete. I've not had chance to look at it since I pushed it up, but I wanted to come up with some test cases that'd check `override` and `overrideAttrs` behave as expected.

Any ideas/suggestions/etc there would be helpful!

I also wonder if the implementation can be simplified using `lib.fix` or `lib.mkOverridable` (etc)? I think this isn't possible because `finalAttrs` should also include `finalPackage`.
