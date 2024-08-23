From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.3.1 -> 0.3.2
Date: Fri, 23 Aug 2024 20:30:28 +0000
Message-ID: <336756.c2307768862@nixpkgs.nixlore.dev>
In-Reply-To: <336756@nixpkgs.nixlore.dev>
References: <336756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336756#issuecomment-2307768862
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336756` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- hatch
- hatch.dist
- python311Packages.uv
- python311Packages.uv.dist
- uv (python312Packages.uv)
- uv.dist (python312Packages.uv.dist)

Seems the issues are showing up on darwin. Best to resolve those first.
