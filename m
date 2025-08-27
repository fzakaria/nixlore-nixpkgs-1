From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Wed, 27 Aug 2025 18:45:17 +0000
Message-ID: <413932.c3229355290@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3229355290
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which amd? I have a framework 13 7840u and the new framework desktop with max+ 395 and in both instances I have no hibernation issues. I did for the 7840u near the release of 25.05 but it has not been an issue for a month or two now.

I have the 7640U. My current config is here, if you're interested: https://github.com/komar007/komar-os/commit/694892231b103a0119f9ad40ad21e69abd2dd299. The current behavior is freeze after resume from hibernate, once every now and then.
It could be caused by something specific in the configuration, like enabled modules, running daemons, etc, but I would basically need to isolate various aspects of the configuration and test each one for a few weeks, so it's basically pointless...
