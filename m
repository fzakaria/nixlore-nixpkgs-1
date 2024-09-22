From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: install libraries with correct sonames
Date: Sun, 22 Sep 2024 17:12:21 +0000
Message-ID: <343706.c2366878867@nixpkgs.nixlore.dev>
In-Reply-To: <343706@nixpkgs.nixlore.dev>
References: <343706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343706#issuecomment-2366878867
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this data exists somewhere in the installer, would it make sense to pull it from there? I don't actually have any Nvidia hardware to test this with, this is just something I ran into while debugging #341219.

I've written a parser to turn the manifest into a sensible json format: https://github.com/Kiskae/nvidia.nix/blob/prototype/pkgs/nvidia-driver/nvidia-installer/parse-manifest.py, but haven't had the time to apply it as to the builder.

Honestly having hardware doesn't make it much easier to verify everything is correct, I mostly just look for things that have historically been problematic.

Anyway, from my side it looks good, but since this is most likely to affect the cuda side I'll ping them for a review.
