From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ctestCheckHook: init, {pdal,gifticlib,zynaddsubfx}: migrate to ctestCheckHook
Date: Fri, 14 Feb 2025 19:08:41 +0000
Message-ID: <379426.c2660075021@nixpkgs.nixlore.dev>
In-Reply-To: <379426@nixpkgs.nixlore.dev>
References: <379426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379426#issuecomment-2660075021
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. Hopefully rerunning the nixpkgs manual build job will fix the intermittent cachix 501 error.

Pinging CMake maintainers here for visibility and their reviews, since `ctest` is part of `cmake` package and I want some more people to take a look at this. Hope I'm not overstepping here - nix-owners already pinged quite a few maintainers of the migrated packages. cc @ttuegel @LnL7.

Also @wolfgangwalther, since they recently worked on `__structuredAttrs` support in setup-hooks, including `cmake` ones. I tested this hook manually for `__structuredAttrs`, but I'm quite new to setup-hooks and there might be some footguns I'm not aware of.
