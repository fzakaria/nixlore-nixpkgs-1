From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Sat, 28 Dec 2024 15:08:28 +0000
Message-ID: <365890.c2564356570@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#issuecomment-2564356570
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the right call for Nix is to remove the `access` checks entirely, since if they're removed, the path lookup proceeds apace?

So, should we PR the version that removes the checks while waiting for the response of upstream, as I previously did? The patch in the current version is what I sent to the Xen devel mailing list - and still no response yet.

@SigmaSquadron
