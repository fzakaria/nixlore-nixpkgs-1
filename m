From: "tjkirch" <tjkirch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Greeter crashes in some combination used with kwin
Date: Fri, 17 May 2024 15:18:10 +0000
Message-ID: <311450.c2117828155@nixpkgs.nixlore.dev>
In-Reply-To: <311450@nixpkgs.nixlore.dev>
References: <311450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311450#issuecomment-2117828155
X-GitHub-Login: tjkirch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have two machines running NixOS with almost identical configurations, but one has an nVidia graphics card (using proprietary driver) and one has an AMD graphics card (using open source driver).  Only the nVidia machine has this problem.  I'm not sure if that's related or if it's chance.

> > Detected locale "C" with character encoding "ANSI_X3.4-1968",
> 
> Do you have some none default locale configured?

All locale settings are set to `en_US.UTF-8` for me, but I saw this warning as well, on both machines.

> Do you have some sddm theme?
> Are you using sddm with plasma?

The only SDDM settings are to use the KWin compositor and Wayland, with Plasma 6.
