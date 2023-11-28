From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11: 545.29.02 -> 545.29.06
Date: Tue, 28 Nov 2023 14:45:21 +0000
Message-ID: <269262.c1829990391@nixpkgs.nixlore.dev>
In-Reply-To: <269262@nixpkgs.nixlore.dev>
References: <269262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269262#issuecomment-1829990391
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And another concern is if their contents do match, which should be the case, but better be safe than sorry.

As far as I can tell that is the case for these sources, the open-gpu-kernel-modules don't match because the github mirror contains extra `.github` files.

If https://github.com/aaronp24/nvidia-versions is still true, those repositories are literally emptied and overwritten with the tarballs from the cdn for each release.
