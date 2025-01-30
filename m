From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Thu, 30 Jan 2025 20:18:30 +0000
Message-ID: <359496.c2625491643@nixpkgs.nixlore.dev>
In-Reply-To: <359496@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#issuecomment-2625491643
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 359496`
> 
> ### `aarch64-darwin`
> ❌ 17 packages failed to build:
> * fira-math
> * notonoto
> * notonoto-hs
> * python312Packages.fontmake
> * python312Packages.fontmake.dist
> * python312Packages.gftools
> * python312Packages.gftools.dist
> * python312Packages.notobuilder
> * python312Packages.notobuilder.dist
> * python313Packages.fontmake
> * python313Packages.fontmake.dist
> * python313Packages.gftools
> * python313Packages.gftools.dist
> * python313Packages.notobuilder
> * python313Packages.notobuilder.dist
> * smc-chilanka
> * smc-manjari
> 
> ✅ 4 packages built:
> * python312Packages.ttfautohint-py
> * python312Packages.ttfautohint-py.dist
> * python313Packages.ttfautohint-py
> * python313Packages.ttfautohint-py.dist

I'm not sure why it refuses to build the fonts here cause locally it works. I can patch the other packages to make sure they build without issue.
