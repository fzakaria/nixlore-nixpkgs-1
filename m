From: "jameschubbuck" <jameschubbuck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Wed, 19 Feb 2025 01:22:48 +0000
Message-ID: <347792.c2667287192@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2667287192
X-GitHub-Login: jameschubbuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to run muvm on my machine (M1) with Asahi and NixOS using this module, but I kept getting same thread panic error as @diegobfernandez and @Liamolucko. I tried updating muvm, [libkrun](https://github.com/containers/libkrun), and [libkrunfw](https://github.com/containers/libkrunfw), along with applying muvm [PR #38](https://github.com/AsahiLinux/muvm/pull/38), but to no avail. Has anyone else found a way of running muvm on Asahi on NixOS? @RossComputerGuy, it seems you have spent some time thinking about this and help would be appreciated. Being able to use wine to run windows executables would be quite nice. Currently, the method proposed by @bhenson in [NixOS Discourse](https://discourse.nixos.org/t/running-wine-on-nixos-on-apple-silicon/45884), while a bit unorthodox, has been the most functional that I have come across.
