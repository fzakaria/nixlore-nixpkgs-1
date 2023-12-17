From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: recommend lockfiles are fetched rather than vendored
Date: Sun, 17 Dec 2023 16:45:55 +0000
Message-ID: <273487.c1859220961@nixpkgs.nixlore.dev>
In-Reply-To: <273487@nixpkgs.nixlore.dev>
References: <273487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273487#issuecomment-1859220961
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not much a fan of a lockfile monorepo either unless it is heavily automated with bots. 

A pastebin which for example computes the `fetchurl` or `fetchpatch` hash for you, and which allows you to render a diff against files on other urls would be far better. Hosting such a service, where anyone may upload nearly anything, may be too much trouble however.

> What is the intended action if upstream doesn't respond to PRs?

I did not "decide" this in the PR, since i do not know. Piling up multiple open PRs however, all adding a lockfile, would in concert make a convincing argument for upstream to just merge one.
