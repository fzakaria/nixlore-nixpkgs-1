From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sourcehut,sourcehut.*,nixosTests.sourcehut: drop
Date: Fri, 20 Jun 2025 15:11:39 +0000
Message-ID: <417025.c2991981932@nixpkgs.nixlore.dev>
In-Reply-To: <417025@nixpkgs.nixlore.dev>
References: <417025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417025#issuecomment-2991981932
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I am one of the people who were involved into the whole Sourcehut maintenership efforts.
Unfortunately, I have been missing for the past 6 months, as I had too many things on my hands for the whole semester. I am sorry if I have been unresponsive.
As a matter of fact, Sourcehut `git`, `paste` and `meta` still barely worked at the end of 24.11, except we lost the ability to browse Git repos via the Web UI at some point before the 25.05 release (my tests did not catch that, I beg your pardon).

Honestly, I think I _may_ be able to pour some time into it during July and August. In my opinion, the whole service badly needs a rewrite from scratch. It's too complicated to reason about, and who made the whole systemd capability hardening seems to have been long gone.

At this point, since upstream is also facing maintenance issues (dropping support for two major distros is bad, dropping support for Debian is tragic), we could just drop everything ourselves and go home.  I honestly don't know if it is worth the effort anymore, unless we have some hardcore Sourcehut fans in our community who are willing to show support for a complete rewrite.
