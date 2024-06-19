From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Wed, 19 Jun 2024 07:13:55 +0000
Message-ID: <320597.c2177923904@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2177923904
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How exactly do I turn this on? I've compiled something like `.#pkgsExtraHardening.gqrx` but only see `x86_Thread_features:` in /proc/$PID/status. I see `user_shstk` in /proc/cpuinfo (I'm on zen4) and am running:

`Linux monomyth 6.8.11-xanmod1 #1-NixOS SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980 x86_64 GNU/Linux`
