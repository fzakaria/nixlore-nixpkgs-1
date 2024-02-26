From: "weiwen99" <weiwen99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Mon, 26 Feb 2024 13:17:47 +0000
Message-ID: <290731.c1964125798@nixpkgs.nixlore.dev>
In-Reply-To: <290731@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#issuecomment-1964125798
X-GitHub-Login: weiwen99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > just tested the new pkg provided by the new pr. but got errors and exited immediately when I run `warp-terminal`.
> > I have Nvidia 3090 GPU with the Nvidia driver, and the `glxgears` program runs OK.
> > both version = "0.2024.02.20.08.01.stable_02" and "_01" will cause the same issue.
> 
> What version of the nvidia driver are you using?
> 
> I was able to get it to run on my nvidia system but I only tried with the `beta` (550.40.07) and with the latest `production` (550.54.14) (not merged yet but see #290938).

very glad to hear it can work in your system. my driver version:
```
NVIDIA Driver Version: 545.29.06
NVML Version: 12.545.29.06
NV-CONTROL Version: 1.29
```
