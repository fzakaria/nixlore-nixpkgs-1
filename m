From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.12.0 -> 4.13.0
Date: Tue, 14 Jan 2025 06:10:10 +0000
Message-ID: <354671.c2589112719@nixpkgs.nixlore.dev>
In-Reply-To: <354671@nixpkgs.nixlore.dev>
References: <354671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354671#issuecomment-2589112719
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favour of https://github.com/NixOS/nixpkgs/pull/373564.

After discussion with @jthulhu, the current plan is to switch directly to the latest Lean version (currently 4.15) but also including commits in the history for the interim versions.

See also:
> As discussed https://github.com/NixOS/nixpkgs/pull/331445#issuecomment-2335143842 the intention is to update Lean one version at a time, until the latest stable version, currently 4.13.0.

So, with the new plan, the interim versions won't end up in cache.nixos.org, but hopefully Lean will be up to date (soon) in nixpkgs.
