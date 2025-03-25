From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.13.7-zen1 -> 6.14-zen1, linuxKernel.kernels.linux_lqx: 6.13.7-lqx1 -> 6.13.8-lqx1
Date: Tue, 25 Mar 2025 22:34:14 +0000
Message-ID: <392507.c2752696580@nixpkgs.nixlore.dev>
In-Reply-To: <392507@nixpkgs.nixlore.dev>
References: <392507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392507#issuecomment-2752696580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should probably wait for 6.14-lqx to release now that 6.14-zen1 is out.
> 
> Historically the `lqx` kernels took a much longer time to bump major kernel versions than `zen`. I am not sure if it is still the case, but I would merge this PR as-is and eventually once upstream releases `6.14-lqx` I would bump it in another PR.

Liquorix has been uploading pretty soon after Zen for the past few releases so I just kind of assumed that that was the standard. I'm all good to have this merged now. Thanks for the info!
