From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 23 Jan 2025 09:36:01 +0000
Message-ID: <367695.c2609321259@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2609321259
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed there's a mention of `hipblaslt` in the PR scope, maybe this is a dumb question, but will this PR eventually fix hipblaslt so that [pytorch can unbreak with `rocmSupport = true`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/torch/default.nix#L227)?
> 
> I ask because I think that one what's causing [exo](https://github.com/exo-explore/exo/) to fail with [rocmSupport = true on my PR to update it](https://github.com/NixOS/nixpkgs/pull/376032).

This PR could also unbreak ROCm: https://github.com/NixOS/nixpkgs/pull/375850

I don't know how long it will take to finish that short-term fix, vs updating to 6.3.1.
I'm assuming working on and merging such a shot-term fix makes sense, since someone above at some point wrote that `pytorch` is not built against 6.3 yet upstream.
