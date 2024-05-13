From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 13 May 2024 19:46:44 +0000
Message-ID: <279789.c2108672195@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2108672195
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed Archlinux has [this patch](https://github.com/archlinux/linux/commit/c3c26154d77465013db79d1a3fad0fd2563257f0) in their kernel, to "skip simpledrm if nvidia-drm.modeset=1 is set". It could be relevant to the issues that @jys1670 mentioned were introduced with 1ed5df1e703135d2d6814a761ce67e6e8073af30 -- if the user has an Nvidia gpu.

Though, I have an AMD gpu and still get the same err=-22 when loading edid firmware.
