From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 23.2.1 -> 23.2.2
Date: Thu, 26 Oct 2023 12:15:28 +0000
Message-ID: <263305.c1780997181@nixpkgs.nixlore.dev>
In-Reply-To: <263305@nixpkgs.nixlore.dev>
References: <263305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263305#issuecomment-1780997181
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Flagging as security-relevant because of [CVE-2023-5367](https://github.com/advisories/GHSA-q38f-wwqq-rr3v), [CVE-2023-5380](https://github.com/advisories/GHSA-294c-hpxh-5qrx) & [CVE-2023-5574](https://github.com/advisories/GHSA-79x6-r5x5-fvqw).
> 
> Not sure if it's reasonable to apply the patches themselves or whether to just go to 23.2 on 23.05 which seems to be affected as well.

It's probably feasible to bump 23.05 to 23.2 as well. Xwayland is pretty stable.
