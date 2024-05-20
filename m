From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Mon, 20 May 2024 11:42:54 +0000
Message-ID: <312811.c2120290509@nixpkgs.nixlore.dev>
In-Reply-To: <312811@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#issuecomment-2120290509
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean for all of nvidia_x11, or just libXNVCtrl?

libXNVCtrl

> Looking at other Linux distributions, at least Arch patches libXNVCtrl similarly.

Seems like the patch belongs in NVIDA/nvidia-settings then, let's aim to eventually move it there.
