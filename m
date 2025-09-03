From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mission Center does not show GPU stats on AMD GPU
Date: Wed, 03 Sep 2025 08:31:50 +0000
Message-ID: <294143.c3248224622@nixpkgs.nixlore.dev>
In-Reply-To: <294143@nixpkgs.nixlore.dev>
References: <294143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294143#issuecomment-3248224622
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@GaetanLepage](https://github.com/GaetanLepage) Using the `steam-run` hint from [@qwertychouskie](https://github.com/qwertychouskie) and strace, I was able to fix this on my machine by adding `libdrm` to the `missioncenter-magpie` wrapper in `package.nix`. Still new to NixOS, Are there any considerations to making this modification? Also, is there a possibility this would resolve the reports of similar issues for Nvidia GPU's?

Thanks for looking at this. I opened #439782.
Can you confirm it works when building `mission-center` from this branch?
It could maybe resolve other similar issues. Do you think of one in particular? The best thing is to try ;)
