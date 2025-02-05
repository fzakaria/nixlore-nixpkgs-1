From: "Ladas552" <Ladas552@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Wed, 05 Feb 2025 16:29:16 +0000
Message-ID: <372135.c2637424043@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2637424043
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird that yours worked

I should probably provide more of my findings and also my specs for clarity

Specs:
Nvidia 860m. sync enabled and open=false options in nixos configuration

Findings:
the commit that works for me is `9db269672dbdbb519e0bd3ea24f01506c135e46f`. And it isn't just osu, there is some commit for other package that breaks osu-lazer-bin in my case. Because when I try running osu from the rev, it doesn't work properly. While when I fully rebuild system from the rev, osu does pickup my nvidia card

Adding SDL packages that are mentioned in previous message doesn't work, as you expressed. So sdl versions aren't the one to blame.
