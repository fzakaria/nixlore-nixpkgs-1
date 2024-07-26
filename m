From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.torch: Fix torch
Date: Fri, 26 Jul 2024 21:44:38 +0000
Message-ID: <273536.c2253549470@nixpkgs.nixlore.dev>
In-Reply-To: <273536@nixpkgs.nixlore.dev>
References: <273536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2253549470
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's promising! This PR doesn't actually build the C code anyway, it just downloads binaries too. Most of the code in this PR is for getting the precompiled `liblantern` and `libtorch` binaries to talk to the correct Nix CUDA installation.

Getting the correct version of CUDA bundled along with the R package will simplify the Nix code.
