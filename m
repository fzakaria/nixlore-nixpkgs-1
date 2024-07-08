From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/geoclue2: not working because Mozilla Location Service is retiring
Date: Mon, 08 Jul 2024 05:56:23 +0000
Message-ID: <321121.c2213088585@nixpkgs.nixlore.dev>
In-Reply-To: <321121@nixpkgs.nixlore.dev>
References: <321121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321121#issuecomment-2213088585
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module update PR is up at #325430. Not ideal, but it should help lead users to solutions in broken installations.

I'd argue that next steps here are:

- [ ] Update the module to accept all available settings in case users need to customize it further to find resolution
- [ ] Long term, find an alternative to default to. The recent announcement of https://beacondb.net/ might be the sort of thing we're looking for.
