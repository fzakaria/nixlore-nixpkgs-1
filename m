From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: include systemd-boot-random-seed.service
Date: Wed, 28 Feb 2024 12:07:29 +0000
Message-ID: <292061.c1968845855@nixpkgs.nixlore.dev>
In-Reply-To: <292061@nixpkgs.nixlore.dev>
References: <292061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292061#issuecomment-1968845855
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably a good time to add a nixos test to make sure we're actually doing random-seed stuff the way we should be... Like, we can put a service ordered before this one to ensure the boot loader was able to update the random seed, and then a service *after* this one to make sure we're changing it too. And same sort of stuff for the system random seed.

I dunno, if that's too out of scope and you want to do that in another PR, I'd understand.
