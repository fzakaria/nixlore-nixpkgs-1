From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/headscale: test dns records config
Date: Wed, 26 Feb 2025 19:34:44 +0000
Message-ID: <384749.c2686010664@nixpkgs.nixlore.dev>
In-Reply-To: <384749@nixpkgs.nixlore.dev>
References: <384749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384749#issuecomment-2686010664
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm fine with adding to the test but let's not unnecessarily clutter `settings`. They already work today.
> 
> More validation of the headscale config can't be a bad thing. Since most of the headscale options are already exported, it seems strange not to add these.

Please read https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count.
There shouldn't have been this many options to start with.
