From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 20 Mar 2024 12:51:46 +0000
Message-ID: <293838.c2009496281@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2009496281
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Especially, calling a feature you don't like "eye-candy" in a derogatory way is not okay.

I am not arguing against ~~eye-candy~~ all-in-one forges. I am arguing against refusing other, less typical sites - that are being refused with no reason besides "less than any%" or "they doesn't look cool on that search engine".

And such reasons in a codebase with things like `fetchcvs` and `fetchpijul` are less than convincing.

> I have never encountered any repository whose primary forge web site was not reachable by HTTP

If that "less than any%" argument is not a reasonable motivation for removing fetchers like `fetchpijul` and `fetchsvn` from Nixpkgs codebase, then this is not a reasonable motivation to not allow non-HTTP-reachable forges as possible values for `meta.repository`.

> Focusing on this is whataboutism and derailing the conversation.

This is not whataboutism when the whatabout is happening right now.

Other technologies, older and newer, for reaching source code repositories still exist.
Even those that are considered "deprecated", "obsoleted" (typically in a derogatory way) still work fine despite not being popular or hyped.

Further, even that ubiquitous HTTP is somewhat obsoleted by HTTPS nowadays - the web browsers I use scream when an HTTP(-no-S) link is clicked. 
(Indeed, I could bet a chocolate bar that _you have never encountered any repository whose primary forge web site was not reachable by HTTP**S**_.)

> instead of constructively working towards a solution that fits the needs of those who ask for it

A solution that **allows** non-HTTP-reachable links **along with** HTTP-reachable ones certainly fits the needs of those who ask for HTTP-reachable links.

Why **not allowing anything** besides HTTP-reachable links? This arbitrary restriction benefits no one.

What reasons were given for such discrimination?

> while also taking your concerns into account.

Since you bring this about, summarizing my concerns:

- Not banishing otherwise valid values with questionable reasons like "it does not look good enough on this particular search engine" or "I have not ever seen this before"
- Making that meta attribute future-proof
- Not automatic filling fields
  -  Based on questionable heuristics like inspecting opaque fields
    - Questionable heuristics that introduced bugs in otherwise functioning code already in the Nixpkgs codebase, yay!
