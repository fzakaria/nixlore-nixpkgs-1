From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.torch: Fix torch
Date: Wed, 24 Jul 2024 03:19:24 +0000
Message-ID: <273536.c2246784922@nixpkgs.nixlore.dev>
In-Reply-To: <273536@nixpkgs.nixlore.dev>
References: <273536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2246784922
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look.

Ideally, compiling from source would be an option, but I couldn't figure it out, and I spent a good amount of time trying to debug it. Maybe someone from the CUDA team could help though.

Worst case scenario, we just keep downloading the binaries.

If #328980 just works with the GPU, it would make the nix code a lot cleaner as we just download one binary.
However, I won't assume it does work with the GPU until someone tests it.
