From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Thu, 03 Oct 2024 00:03:44 +0000
Message-ID: <346018.c2390088144@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-2390088144
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, from looking at current nixpkgs recurseIntoAttrs is used to evaluate all of the packages of a kernel. (same mechanism as python3[minor]Packages)

Currently RT kernels aren't recursed into and I would propose to do the same for all the variants except latest stable and latest lts.

Will open a PR as draft with that specific change.
