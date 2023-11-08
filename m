From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages.cuda-samples: misc bumps and fixups
Date: Wed, 08 Nov 2023 00:19:28 +0000
Message-ID: <266115.c1800704245@nixpkgs.nixlore.dev>
In-Reply-To: <266115@nixpkgs.nixlore.dev>
References: <266115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266115#issuecomment-1800704245
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Better to have it absent than to throw and break evaluation in a way that can't easily be overridden.
> 
> Is it?

To clarify, it's not "break" in the sense that the derivation has `broken = true` -- I'm replacing `builtins.throw` which would "break" evaluation entirely.
