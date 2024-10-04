From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia.withPackages fails when installing Flux
Date: Fri, 04 Oct 2024 12:13:07 +0000
Message-ID: <346179.c2393567040@nixpkgs.nixlore.dev>
In-Reply-To: <346179@nixpkgs.nixlore.dev>
References: <346179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346179#issuecomment-2393567040
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had time to dig into this yet, but there was an outstanding issue related to CUDA/hardware specific libraries in general, discussed in the original PR here: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1802480247.

However, it looks a bit like a straightforward version incompatibility. One thing to try might be to bump the General registry.
