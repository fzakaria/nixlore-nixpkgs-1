From: "dalto8" <dalto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Mon, 27 May 2024 15:58:41 +0000
Message-ID: <310121.c2133760988@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2133760988
X-GitHub-Login: dalto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, reading this issue, there's no longer a convenient way to install VMWare aside from manually downloading the bundle from Broadcom and manually installing it?
> 

You can add the overlay provided [here](https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2118349018).  It worked for me.  However, vmware needs patching to work with kernel 6.9 so you may need to use an older kernel.
