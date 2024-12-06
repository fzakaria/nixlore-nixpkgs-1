From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware video driver crashes loading GLX if 3D acceleration is on after upgrading to 24.11
Date: Fri, 06 Dec 2024 20:03:47 +0000
Message-ID: <362294.c2524063075@nixpkgs.nixlore.dev>
In-Reply-To: <362294@nixpkgs.nixlore.dev>
References: <362294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362294#issuecomment-2524063075
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run VMWare Workstation 16 on windows 10. No issues with the 3D acceleration since forever. The upgrade to 24.11 is the first time I had to turn off the acceleration. Windows 11 has its hypervisor enabled for some security services which is incompatible with this version of VMWare. This is a company laptop with a standard configuration so I can neither demand tweaking the registry to get rid of the hypervisor (even though I know how to do that) nor updating to the next version of VMWare which is compatible with the hypervisor. Hence keeping Windows 10. I have never installed custom kernels in NixOS, will have to read up on that.
