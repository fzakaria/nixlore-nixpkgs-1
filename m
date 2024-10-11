From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Power Modes in Quick Settings not appear in latest build & consider updating to GNOME 46.5
Date: Fri, 11 Oct 2024 14:43:31 +0000
Message-ID: <347837.c2407565562@nixpkgs.nixlore.dev>
In-Reply-To: <347837@nixpkgs.nixlore.dev>
References: <347837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347837#issuecomment-2407565562
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Did it work for you before?

It work before, but in this month I get this problems, but it not consistent behaviour. But it still persist for now
>     2. What does `powerprofilesctl` command say?

It say : 
```shell
[anifyuli@ThinkPad-X280:~]$ powerprofilesctl 
  performance:
    CpuDriver:	intel_pstate
    Degraded:   no

* balanced:
    CpuDriver:	intel_pstate
    PlatformDriver:	placeholder

  power-saver:
    CpuDriver:	intel_pstate
    PlatformDriver:	placeholder
```

>     3. What hardware do you have?

I just use ThinkPad X280 with 8 gigs RAM & 256GB M.2 SATA SSD. It use Intel Core i5 8350U, Intel UHD 620
