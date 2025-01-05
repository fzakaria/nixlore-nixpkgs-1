From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsa-ucm-conf: fix hardcoded FHS paths
Date: Sun, 05 Jan 2025 20:07:50 +0000
Message-ID: <371108.c2571737380@nixpkgs.nixlore.dev>
In-Reply-To: <371108@nixpkgs.nixlore.dev>
References: <371108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371108#issuecomment-2571737380
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a bit of a bug in the CI automation of nixpkgs if you ask me but it only goes wrong once every ~3mo, so for now people just seem to live with it :)

It's not supposed to go wrong anymore. code-owners-v2 has fixed this for code-owner review requests and if it wasn't for the recent change from ofborg to GA for maintainer requests, it wouldn't happen for those cases either.

So yes, it was a bug, but a very recent one, introduced yesterday, fixed today.
