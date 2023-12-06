From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 9.9.2 -> 9.10.0
Date: Wed, 06 Dec 2023 23:29:12 +0000
Message-ID: <272139.c1843853253@nixpkgs.nixlore.dev>
In-Reply-To: <272139@nixpkgs.nixlore.dev>
References: <272139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272139#issuecomment-1843853253
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed I had to change the settings too to use the OS git binary. Forgot to mention that to @sheepforce…
> 
> However, it still seems (from this comment) that they have an issue related to `libGL` missing from the package `buildInputs`. Not sure it’s related though. Let me give them a heads up in the original issue to avoid polluting the PR.
> 
> In any case, if this needs fixing, it should belong in another PR, right?

up to you, i don't have strong preference.

as for git issue, it should be possible to patch gitkranen so that it always uses git from nixpkgs.
