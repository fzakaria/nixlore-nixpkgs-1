From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-merge-bot needs to market itself somehow
Date: Fri, 22 Aug 2025 19:51:58 +0000
Message-ID: <378214.c3215451897@nixpkgs.nixlore.dev>
In-Reply-To: <378214@nixpkgs.nixlore.dev>
References: <378214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378214#issuecomment-3215451897
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On unsuccessful attempts to use the merge bot (by folks who the rules say should not be able to merge, say, or because it's not approved), `@NixOS/nixpkgs-merge-bot` will comment with "I can't merge this PR because <reason>. See the <rules>. Once this PR is able to be merged by me, <GitHub ids>, you can comment `@NixOS/nixpkgs-merge-bot` and I'll do so."
>
> This would be implemented in the part of the merge bot that listens to notifications. I'm not familiar enough with that (is it a webhook?) to say, but it would live next to the merge code.

I'm pretty sure this already happens, at least in principle. It probably doesn't report as detailed information, but it certainly says these things. See https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20is%3Aopen%20commenter%3Aapp%2Fnixpkgs-merge-bot%20.

Edit: Because this one is a bit harder to find, here is also one where a non-maintainer tried to merge: https://github.com/NixOS/nixpkgs/pull/423766#issuecomment-3065951866
