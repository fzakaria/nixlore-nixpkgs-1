From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `linuxKernel.packages.linux_6_15.nvidia_x11_latest_open`
Date: Thu, 29 May 2025 19:25:39 +0000
Message-ID: <411829.c2920366992@nixpkgs.nixlore.dev>
In-Reply-To: <411829@nixpkgs.nixlore.dev>
References: <411829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411829#issuecomment-2920366992
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A new version of NVIDIA driver has been released. See: https://www.nvidia.com/en-us/drivers/details/245537/

Yeah, PR is already up and running a build, looks like the proprietary driver is still affected by this issue. No failure for the open driver yet but it might not have been built.
