From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.3.1 -> 0.3.2
Date: Fri, 23 Aug 2024 22:12:49 +0000
Message-ID: <336756.c2307873561@nixpkgs.nixlore.dev>
In-Reply-To: <336756@nixpkgs.nixlore.dev>
References: <336756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336756#issuecomment-2307873561
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `sandbox = true` to my `nix.conf` and got this:

Result of `nixpkgs-review pr 336756` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- hatch
- hatch.dist
- python311Packages.uv
- python311Packages.uv.dist
- uv (python312Packages.uv)
- uv.dist (python312Packages.uv.dist)

so the issue is something environmental
