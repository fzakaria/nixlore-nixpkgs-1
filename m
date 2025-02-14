From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unl0kr: too many attempts to activate: giving up on steam deck
Date: Fri, 14 Feb 2025 20:37:53 +0000
Message-ID: <377004.c2660220101@nixpkgs.nixlore.dev>
In-Reply-To: <377004@nixpkgs.nixlore.dev>
References: <377004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377004#issuecomment-2660220101
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adding [@hustlerone](https://github.com/hustlerone) as maintainer of the module.
> 
> [@StillerHarpo](https://github.com/StillerHarpo) any chance you can share the contents of `/etc/unl0kr.conf`? or perhaps you've placed a config in the other places it checks: `/usr/share/unl0kr/unl0kr.conf`, `/usr/share/unl0kr/unl0kr.conf.d`, or `/etc/unlokr.conf.d`? that log line (`The ini file contains unkown key: id`) is likely referring to one of these config files.

The issue looks to be more nuanced since I have a shared config across machines and the ini files should be exactly the same
