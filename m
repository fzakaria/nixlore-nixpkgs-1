From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: PRIME offloading: Explain how to run Xorg on Intel
Date: Sat, 31 May 2025 20:02:48 +0000
Message-ID: <412648.c2925677370@nixpkgs.nixlore.dev>
In-Reply-To: <412648@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648#issuecomment-2925677370
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Gerg-L Are you suggesting that enabling `.offload.enable` should automatically add `"modeset"` or `"amdgpu"` respectively to `services.xserver.videoDrivers`?

Yes.

> Sounds plausible, but I cannot judge if there might be some cases where you want `X` to run on nvidia always, for some reason, maybe there are use cases for that?

not that i'm aware of

The current "solution" of adding modesetting to videoDrivers is adding three sections to the xorg.conf which shouldn't/isn't needed
