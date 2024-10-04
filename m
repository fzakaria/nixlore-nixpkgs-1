From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia.withPackages fails when installing Flux
Date: Fri, 04 Oct 2024 15:50:17 +0000
Message-ID: <346179.c2394001943@nixpkgs.nixlore.dev>
In-Reply-To: <346179@nixpkgs.nixlore.dev>
References: <346179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346179#issuecomment-2394001943
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't had time to dig into this yet, but there was an outstanding issue related to CUDA/hardware specific libraries in general, discussed in the original PR here: [#225513 (comment)](https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1802480247).

Thanks, I didn't know about this issue, but I assumed CUDA wouldn't be working yet.
 
> However, it looks a bit like a straightforward version incompatibility. One thing to try might be to bump the General registry.

Yes, it looks like some straightforward incompatibility. Installing using `Pkg` inside `julia-bin` works well. But that of course defeats the purpose of using Nix.
