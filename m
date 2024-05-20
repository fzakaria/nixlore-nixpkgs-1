From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Mon, 20 May 2024 00:09:36 +0000
Message-ID: <312811.rc1606131247@nixpkgs.nixlore.dev>
In-Reply-To: <312811.rc1606054078@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.rc1606054078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1606131247
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/libxnvctrl-build-shared-340.patch b/pkgs/os-specific/linux/nvidia-x11/libxnvctrl-build-shared-340.patch

Oh I didn't notice the `$(AR)` part, I was naive to think they had some kind of a generic rule for linkage...
