From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option for password unlock retries + fix annoying issue
Date: Fri, 16 May 2025 06:53:31 +0000
Message-ID: <407078.c2885813551@nixpkgs.nixlore.dev>
In-Reply-To: <407078@nixpkgs.nixlore.dev>
References: <407078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407078#issuecomment-2885813551
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tell me a single situation where you went "man, I wish I was dropped in emergency mode for typing my password wrong 3 times even though i know i set up everything correctly".
> 
> In principle, when something fails, emergency mode is useful. That's what it's for. Your comment is adversarial and I'm not very willing to entertain it beyond that. I would close this on that basis alone but the congruence with scripted initrd is all that's leaving it open.

Putting your password wrong enough times **leads to a failure**. This is undesirable behavior 99% of the time.
