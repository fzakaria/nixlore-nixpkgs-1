From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta: 560.31.02 -> 565.57.01
Date: Wed, 23 Oct 2024 11:23:49 +0000
Message-ID: <350530.c2431793316@nixpkgs.nixlore.dev>
In-Reply-To: <350530@nixpkgs.nixlore.dev>
References: <350530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350530#issuecomment-2431793316
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works well.
> 
> Do you happen to know anything about why Firefox crashes on wakeups?

The only immediate thing I would check is `hardware.nvidia.powerManagement.enable`, since that enables `NVreg_PreserveVideoMemoryAllocations`.

But there are so many moving parts involved in suspend/resume when it comes to firefox and the nvidia driver that its impossible to be more specific without an actual error.
