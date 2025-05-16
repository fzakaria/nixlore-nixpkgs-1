From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 14:36:09 +0000
Message-ID: <407629.c2886906046@nixpkgs.nixlore.dev>
In-Reply-To: <407629@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#issuecomment-2886906046
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yeah. But these hooks are also really not very discoverable
> 
> How about a follow-up treewide that adds the hook to all packages with udev output? `nix-locate` can trivially find all packages with udev output.

Yeah we could do a one-off effort like that, but that won't ensure that future packages will have the hook added. But ok, perfect is the enemy of good, these are not arguments against this PR, just reflections triggered by it.
