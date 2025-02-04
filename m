From: "andreaswolf" <andreaswolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zdns: 2024-04-09-unstable -> 2.0.0
Date: Tue, 04 Feb 2025 13:48:41 +0000
Message-ID: <379184.c2634024393@nixpkgs.nixlore.dev>
In-Reply-To: <379184@nixpkgs.nixlore.dev>
References: <379184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379184#issuecomment-2634024393
X-GitHub-Login: andreaswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ah, good to hear that I'm not the only one… I thought it was some weird problem with my local DNS resolver, but it seems to be a general problem.
> > I agree that tests should not depend on internet access in general, I'll file an upstream bug.
> 
> I believe we typically disable any tests in nixpkgs that require internet because the sandbox restricts access. I don't necessarily agree that it is an upstream bug.

Okay. I'll try finding out how that is usually done and adjust my PR accordingly.

Anyways, the tests fail for me locally as well. Probably an issue with Go's DNS stuff, I'm not deeply into that or the language in general, so this is just educated guessing from reports of similar problems I've seen elsewhere.
