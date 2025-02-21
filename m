From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.12.14-lqx1 -> 6.12.16-lqx1
Date: Fri, 21 Feb 2025 22:21:24 +0000
Message-ID: <384049.c2675737785@nixpkgs.nixlore.dev>
In-Reply-To: <384049@nixpkgs.nixlore.dev>
References: <384049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384049#issuecomment-2675737785
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > 1. Do the changes to Zen / Lqx still require manual review from a committer since it’s not located in pkgs/by-name?
> > ```
> 
> Yes.
> 
> > ```
> > 2. What’s the process for testing the kernel once it’s built? I want to ensure I did it correctly.
> > ```
> 
> Ideally you would build it locally and add it in your local configuration, but we do have some automated tests that build the kernel and boots it using NixOS VM Tests (like any other kernel), so in general if it builds in OfBorg it means it is working.
> 
> > You should add it, because if it's not there, problems may arise.
> 
> The reason that the commit messages need to be accurate is because this is what OfBorg uses to run the tests. Also because of [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) guidelines.

Thanks for the info! The incorrect commit message was accidental on my part and should be fixed now.
