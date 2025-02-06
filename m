From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Thu, 06 Feb 2025 08:57:53 +0000
Message-ID: <379406.c2639201250@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#issuecomment-2639201250
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review says PFLOTRAN is the only package broken by this update, which is an acceptable breakage for me. I haven't tested the python bindings, but the rest looks good to me.
> 
> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 379406`
> 
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> ✅ 9 packages built:

Thank you for your tests, maybe we can apply the patch to pflotran which fix the build or wait for next release.
I am also wondering how many packages depending on petsc want the optimized feature. 
Maybe we can set petsc-optimized=true by default.
Petsc has many optional dependency, some are commonly used like hdf5, would you like some petsc varient (petsc_minimal petsc petsc_full) just like ffmpeg does.
