From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: 0.15.0 -> 0.15.0-unstable-2025-02-21
Date: Sat, 01 Mar 2025 10:20:07 +0000
Message-ID: <384610.c2692125004@nixpkgs.nixlore.dev>
In-Reply-To: <384610@nixpkgs.nixlore.dev>
References: <384610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384610#issuecomment-2692125004
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we `fetchpatch` my pending PR upstream:
- https://github.com/tectonic-typesetting/tectonic/pull/1131

... I can fix the passthru.tests on tectonic/master ([build log](https://github.com/bryango/nix-build-action/actions/runs/13603682400/job/38032666565)). Let's hope that upstream picks that up, then our job for the next release would be easy. The experimental package.nix is here:
- https://github.com/NixOS/nixpkgs/compare/master...bryango:nixpkgs:tectonic
