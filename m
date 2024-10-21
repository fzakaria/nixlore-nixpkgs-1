From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Pacages.lancedb: 0.13.0 -> 0.14.0
Date: Mon, 21 Oct 2024 02:59:15 +0000
Message-ID: <347638.c2425457546@nixpkgs.nixlore.dev>
In-Reply-To: <347638@nixpkgs.nixlore.dev>
References: <347638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347638#issuecomment-2425457546
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 347638` at [91619dd](https://github.com/NixOS/nixpkgs/commit/91619dd1330075ac8f7d09cc5369a07e1029d9a9) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> ❌ 4 packages failed to build:
> 
>     * python311Packages.graphrag
> 
>     * python311Packages.lancedb
> 
>     * python312Packages.graphrag
> 
>     * python312Packages.lancedb

Huh, it built for me when I submitted this. Can you check what the actual error is? When I try to run the build locally now, it's failing, but the failure is in building the pylance project. Not actually lancedb.
