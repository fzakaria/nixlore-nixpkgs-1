From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.withPackages: use mkDerivation (finalAttrs: { ... }) instead of buildEnv
Date: Sun, 26 May 2024 01:03:15 +0000
Message-ID: <312945.c2131852996@nixpkgs.nixlore.dev>
In-Reply-To: <312945@nixpkgs.nixlore.dev>
References: <312945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312945#issuecomment-2131852996
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any plan to de-duplicate with the buildEnv script?
> 
> Am I allowed to use the one in `build-support/build-env`? At some point I got the notion that folders should be self contained, but maybe it's just a `by-name` rule. I wouldn't mind using the same script.

I think, you are allowed. If we can get the script no by path but via an attribute, that would be better.
