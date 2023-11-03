From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-{desktop,server}: 0.60.4 -> 0.61.14
Date: Fri, 03 Nov 2023 20:41:07 +0000
Message-ID: <265276.c1793069340@nixpkgs.nixlore.dev>
In-Reply-To: <265276@nixpkgs.nixlore.dev>
References: <265276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265276#issuecomment-1793069340
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This version can only be used if the prior installed version is 0.60.x. Not sure if we can enforce this at package level, but the 0.60.x upgrade was backported for 22.05 in #253795 since September thanks to @FliegendeWurst .
> 
> We can document it in https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md#backward-incompatibilities-sec-release-2311-incompatibilities
> 
> For example, there is already: "consul has been updated to 1.16.0. [...]. Once a new Consul version has started and upgraded its data directory, it generally cannot be downgraded to the previous version." For Trilium, we also need to mention that users need to run 0.60.X at least once before upgrading to NixOS 23.11.

Really good point. Added an entry to the release note, let me know if it's clear enough.
