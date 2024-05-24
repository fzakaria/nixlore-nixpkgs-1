From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia_x11.settings.libXNVCtrl: reconsider impure deployment
Date: Fri, 24 May 2024 22:04:15 +0000
Message-ID: <314289.c2130424188@nixpkgs.nixlore.dev>
In-Reply-To: <314289@nixpkgs.nixlore.dev>
References: <314289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314289#issuecomment-2130424188
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going by [this upstream comment](https://github.com/NVIDIA/nvidia-settings/blob/b0807ed0b0280699f6fa1e5a1469fec1723f7b23/src/libXNVCtrl/nv_control.h#L24), I would not trust `libXNVCtrl` to work reliably with a different version of the Nvidia driver.  It may happen to work with some version combinations if the protocol versions happen to match, but could break at any time if an update makes the protocols not match.
