From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Mon, 20 May 2024 11:44:56 +0000
Message-ID: <312811.c2120293789@nixpkgs.nixlore.dev>
In-Reply-To: <312811@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#issuecomment-2120293789
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you mean for all of nvidia_x11, or just libXNVCtrl?
> 
> libXNVCtrl

In that case, I would not be opposed to instead replacing the upstream `Makefile`, if you think that would be simpler or easier to maintain.

> > Looking at other Linux distributions, at least Arch patches libXNVCtrl similarly.
> 
> Seems like the patch belongs in NVIDA/nvidia-settings then, let's aim to eventually move it there.

You mean upstream it?
