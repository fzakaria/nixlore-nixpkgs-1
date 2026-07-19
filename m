From: "MaxiHuHe04" <MaxiHuHe04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Sun, 19 Jul 2026 21:52:16 +0000
Message-ID: <412777.c5017506911@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-5017506911
X-GitHub-Login: MaxiHuHe04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess so. My explicit attribute set block does not make a difference. I just used false since you mentioned that
> Docs say MulticastDNS should be true/false/resolve not yes or no. https://man.archlinux.org/man/resolved.conf.5#OPTIONS - but maybe both work.

I also checked some other parts of the resolved.conf man page and it seems to use "yes"/"no" and true/false for booleans interchangeably.
