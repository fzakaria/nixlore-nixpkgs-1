From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 122.0.1 -> 123.0; 115.7.0esr -> 115.8.0esr
Date: Tue, 20 Feb 2024 00:51:28 +0000
Message-ID: <289987.c1953324877@nixpkgs.nixlore.dev>
In-Reply-To: <289987@nixpkgs.nixlore.dev>
References: <289987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289987#issuecomment-1953324877
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While that PR is up for two weeks, my review request appeared only three days ago.

I have limited bandwidth and Firefox source builds take a good chunk of that already. I can only guarantee support for mainline and ESR. 

The maintenance on the other edition has been lacking for a while. We [warned](https://github.com/NixOS/nixpkgs/pull/222701#issuecomment-1481360171) against adding them, because of the cost. The maintainer not being a committer is certainly part of the story, but they also haven't followed up on getting things merged.
