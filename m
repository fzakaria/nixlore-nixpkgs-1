From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Thu, 04 Apr 2024 22:05:27 +0000
Message-ID: <288898.c2038329080@nixpkgs.nixlore.dev>
In-Reply-To: <288898@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#issuecomment-2038329080
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @grahamc do you know why ofBorgs by-name check fails with a file that isn't even touched in this PR?
> 
> > **pkgs.openobserve**: This attribute is manually defined (most likely in pkgs/top-level/all-packages.nix), which is only allowed if the definition is of the form `pkgs.callPackage pkgs/by-name/op/openobserve/package.nix { ... }` with a non-empty second argument.
> 
> while only `juice` is touched in the PR?

(https://github.com/NixOS/nixpkgs/pull/288898#issuecomment-1951346392)

@NobbZ Seems that this is fixed now
