From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrc-get: 1.3.0 -> 1.5.2
Date: Tue, 23 Jan 2024 20:24:43 +0000
Message-ID: <273192.c1906862003@nixpkgs.nixlore.dev>
In-Reply-To: <273192@nixpkgs.nixlore.dev>
References: <273192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273192#issuecomment-1906862003
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> build [fails](https://logs.ofborg.org/?key=nixos/nixpkgs.273192&attempt_id=b28cfb86-4bdc-43ec-ad7f-d875d2d3f8e8) on darwin. link failure due to missing SystemConfiguration -- needs to be added to top-level/all-packages.nix and arguments similar to the Security package.

Thanks for the heads-up, I overlooked the darwin build. Should build now.
