From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dwl` fails to build in custom flake
Date: Wed, 04 Sep 2024 14:37:40 +0000
Message-ID: <339520.c2329248258@nixpkgs.nixlore.dev>
In-Reply-To: <339520@nixpkgs.nixlore.dev>
References: <339520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339520#issuecomment-2329248258
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I'm not sure why it's an issue with my Flake
>
>Because you're not using the `dwl` in nixpkgs, you're using your own package expression, as the nature of dwl is of course to "bring your own code"; why would this relate to nixpkgs?

Point taken. Apologies. I will be closing this issue, as I think it's
relating to `dwl` upstream.

>Also `dwl` is already on `v0.7` in nixpkgs, there's no reason to override the `src`.

It's in v0.7 in master - not unstable, or 24.05. That was why I overrode
it.

>The segfault depends on whatever patches you've added and if they're written correctly, etc.

Yep.

I'll close this issue for now.
