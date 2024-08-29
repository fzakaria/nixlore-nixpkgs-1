From: "MayNoii" <MayNoii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Thu, 29 Aug 2024 22:37:44 +0000
Message-ID: <329450.c2319182334@nixpkgs.nixlore.dev>
In-Reply-To: <329450@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#issuecomment-2319182334
X-GitHub-Login: MayNoii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Currently, there seems to be no assertion prompting you that you need to manually set whether to use the open driver. It will fail with `` The option `hardware.nvidia.open' is used but not defined ``
> 
> I think that's enough to prompt you to set the option? Albeit the wording is some what vague.

It definitely is not clear enough to get an inexperienced user to know what this means (source: myself). Thankfully, I have learned by this point that the best way to troubleshoot NixOS is to search the issues in this repo. Heck, even the option name is a bit confusing: I did not immediately realize the _open_ meant _open source_.
