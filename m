From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable irqbalance per default
Date: Wed, 27 Mar 2024 15:55:33 +0000
Message-ID: <299477.c2023125360@nixpkgs.nixlore.dev>
In-Reply-To: <299477@nixpkgs.nixlore.dev>
References: <299477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299477#issuecomment-2023125360
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just shamelessly taking a comment from [konkor/cpufreq](https://github.com/konkor/cpufreq/issues/48#issuecomment-345753362) (seen from [reddit](https://www.reddit.com/r/Ubuntu/comments/jtw313/why_is_irqbalance_on_my_laptop)):

> * irqbalance doesn't support fully all kernel features to an example a turning on/off core threads supported by the extension. If you have installed irqbalance package and turn off some cores you can get freezes or not working devices like wi-fi, bluetooth, video cards, sound cards...
> 
> * irqbalance is not a part of the Linux kernel.
> 
> * It designed for special server configurations with many RAID/HDD/SDD controllers.
> 
> * Only Debian Flowers have the irqbalance installed because Debian is very Server oriented. Red Hat doesn't have installed irqbalance by default but it doesn't make Red Hat less server OS.
> 
> * It keeps all Linux core threads working so its not good for power saving, especially for laptops.
> 
> * Any user-space application (like games, compilation...) can not get 100% of CPU resources on any thread because it's always sharing this resources with IO tasks.
