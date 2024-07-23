From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Greeter crashes in some combination used with kwin
Date: Tue, 23 Jul 2024 09:11:36 +0000
Message-ID: <311450.c2244675757@nixpkgs.nixlore.dev>
In-Reply-To: <311450@nixpkgs.nixlore.dev>
References: <311450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311450#issuecomment-2244675757
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had this issue ever since plasma6 initially released, but I've also had `hardware.nvidia.modesetting.enable = true;` set much longer than that. This doesn't help or work on hybrid setups with AMD iGPU + Nvidia. I am also not using wayland, my system is all xorg. Has anyone looked into the actual sddm module and/or package ? Random workarounds may incidentally work on some computers, but they don't seem to address or even identify the underlying issue here.
