From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Tue, 03 Dec 2024 19:17:42 +0000
Message-ID: <330751.c2515387919@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2515387919
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am more concerned that the expectation of the community is roughly "stdenv invokes the default builder (i.e., `genericBuild`) with the `-e` shell option, and therefore I can suppress the option to suppress failing commands."

I have seen too many suppressed errors lately, so I actually think it's a nice feature to have to force people to be very explicit in *where* the failure should occur and be OK with that - and not some random "`set +e` and off we go"...
