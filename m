From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: Regression for syscall filters
Date: Thu, 27 Feb 2025 22:12:41 +0000
Message-ID: <385603.c2689224106@nixpkgs.nixlore.dev>
In-Reply-To: <385603@nixpkgs.nixlore.dev>
References: <385603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385603#issuecomment-2689224106
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree systemd-analyze is a fantastic tool. I use it a lot in some of my audit work.
That said, I also think security overreach is a big problem in the security world. Unfortunately a lot of threatmodeling is skipped when considering policy.

I'm not familiar enough with this specific feature to accurately comment on it, but I think the scope of effect is quite large.
I agree with this take: https://github.com/NixOS/nixpkgs/pull/344925#issuecomment-2387206155
Maybe implementing an off switch for the ~@ line or an override so more savvy users can pick a better syscall filter for their usecase.

There's so many plugin possibilities with postgres I think this might be too locked down without an "out".
