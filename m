From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Wed, 05 Feb 2025 13:56:42 +0000
Message-ID: <378580.c2636923509@nixpkgs.nixlore.dev>
In-Reply-To: <378580@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#issuecomment-2636923509
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We fetch the image from the hydra jobs at the moment so it needs to be in `release.nix`.  The `Amis` repo is only concerned with uploading. Not building.  Me and @Mic92 are working on an initiative to move *all* images out of hydra but this is not being worked on actively yet.

The ZFS variant of the amazon image is unmaintained and unused. We do not upload ZFS images. I don't care about ZFS and have no interest in fixing bugs in that image builder as it's kinda cursed. But people got loud when I suggested removing it.
