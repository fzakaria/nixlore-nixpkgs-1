From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Thu, 08 May 2025 12:11:49 +0000
Message-ID: <404663.c2862840503@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2862840503
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GRUB is also on the chopping block. The plan is to someday stop supporting it entirely, at least for EFI.

I doubt it'll be anytime soon. Yes, GRUB (or at least the payload you use in coreboot) is 10 years behind in terms of security patches, but it's the best we got for some requirements (for example, FDE and chainloading off of a different GRUB installation. Not to mention that literally everyone just adds in downstream patches when they get to use it because the FSF is spread so thin that Stallman's reduced into an atom thick film)
