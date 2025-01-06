From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] arpack: add ISO C binding and top arpack-mpi attribute
Date: Mon, 06 Jan 2025 09:55:35 +0000
Message-ID: <367463.c2572760071@nixpkgs.nixlore.dev>
In-Reply-To: <367463@nixpkgs.nixlore.dev>
References: <367463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367463#issuecomment-2572760071
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > oh -- this is only the `arpack-mpi` build that breaks -- that is broken already. there just wasn't an attribute for it. that shouldn't stop this from back porting. it doesn't break anything new and it fixes bugs with `Accelerate`.
> 
> Ah, mh. Maybe that package should be renamed then, because I got the error as something like this:
> 
> ```
> For full logs, run 'nix log /nix/store/43ardz2a2xhlz2f3zknainqvq2wx3bz2-arpack-3.9.1.drv'.
> ```

k. will fix the linker error too and send the PR to master. [edit] tho tests seem to be failing so maybe not.
