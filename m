From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reuse Nixos Installation USB, nixos is permanently stored in my USB
Date: Wed, 16 Jul 2025 12:54:19 +0000
Message-ID: <425231.c3078456801@nixpkgs.nixlore.dev>
In-Reply-To: <425231@nixpkgs.nixlore.dev>
References: <425231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425231#issuecomment-3078456801
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, just having a lost+found folder is symptomatic of having an empty ext2/3/4 filesystem.

I am working on a beginner-friendly NixOS derivative distro that superficially hides the complexity of e.g. all those weird-seeming /dev paths into a more semantically comprehensible package, as in e.g. "flash NixOS to the USB stick I just plugged in". But that is... something for the future.
Right now, using another distro that requires less fiddling is a sensible choice. Have fun, please don't stop exploring!! ^^
