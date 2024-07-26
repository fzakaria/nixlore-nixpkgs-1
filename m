From: "ahuston-0" <ahuston-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to create a docker image with runAsRoot
Date: Fri, 26 Jul 2024 14:04:53 +0000
Message-ID: <325308.c2252848602@nixpkgs.nixlore.dev>
In-Reply-To: <325308@nixpkgs.nixlore.dev>
References: <325308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325308#issuecomment-2252848602
X-GitHub-Login: ahuston-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I see some workarounds there
> 
> Note that those workarounds need to be applied to the VM that dockerTools creates and runs, not the host machine running `nix-build`.
> 
> > and then switch to the new option once this is merged
> 
> It would help if you could test that the patch fixes the problem you were seeing in the first place, and make a note on the pull request to that effect.
> 

Oh yeah no problem. Let me try it after work on both machines.
