From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8125: 9.014.01 -> 9.015.00
Date: Sat, 15 Mar 2025 07:18:44 +0000
Message-ID: <385800.c2726300593@nixpkgs.nixlore.dev>
In-Reply-To: <385800@nixpkgs.nixlore.dev>
References: <385800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385800#issuecomment-2726300593
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I do not doubt the good intentions of our maintainer, I think it would be better, from a security standpoint, to move to a debian mirror instead.
> 
> On another note: Many of these wifi, ethernet drivers are included on the latest mainline kernel, so please consider upgrading.

I implemented the change you requested.
We need it because several recent kernels do not include this ethernet driver.
It may be unnecessary for normal use, but some people may have special needs.
