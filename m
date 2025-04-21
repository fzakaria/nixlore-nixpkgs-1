From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.digimend: 13 -> 13-unstable-2025-01-02
Date: Mon, 21 Apr 2025 19:49:09 +0000
Message-ID: <396730.c2819365176@nixpkgs.nixlore.dev>
In-Reply-To: <396730@nixpkgs.nixlore.dev>
References: <396730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396730#issuecomment-2819365176
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> People involved in digimend have said (#363873) that its preferred to use
> upstream Linux (ie newer kernels) as Digimend itself is 1) unmaintained 2)
> downstream of the development in the kernel.

I had seen the post before the PR. I looked into [hid-bpf](https://docs.kernel.org/hid/hid-bpf.html) and I agree it is a better design and hopefully the future! However I was unable to understand how
to get it working on my system. Presumably I need something else besides the udev rules? I found someone using
huion-siwtcher. https://github.com/dramforever/config/blob/83db60b3604d015d735a6272afa7906f0f77ba7c/sakuya/tablet.nix#L6
but I haven't yet been able to get it to work on my machine.

> I am now of the opinion that there is little benefit in maintaining this

The benefit is that digimend works. I do agree that we should deprecate digimend although first the migration path should be clearly documented.

> Moreover, it is clear that Digimend is no longer actively maintained.

I would say it not actively developed, but it is maintained. In that there are people with a commit bit that care about the package enough to at least make sure it builds.

> I am hesitant to give an affirmative review for these reasons (not that my review means much...)

That ok, if you are no longer using the package, I mostly wanted someone to check it builds for them as well. In the interested of having the unstable channel building I'll merge the PR later today
