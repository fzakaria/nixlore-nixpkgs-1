From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: Regression for syscall filters
Date: Thu, 27 Feb 2025 21:39:01 +0000
Message-ID: <385603.c2689169102@nixpkgs.nixlore.dev>
In-Reply-To: <385603@nixpkgs.nixlore.dev>
References: <385603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385603#issuecomment-2689169102
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SysCallFilter=~${syscalls} is considered bad practice:

I don't think it's bad practice per se: this is the general pro/con thing you have with allow/denylists. However, `systemd-analyze security` is IMHO a good thing to see potential risks. Also, I think with an allow-list we would've had the same issue now, ;-)

Anyways, I'll take a look ~tomorrowish at this.
