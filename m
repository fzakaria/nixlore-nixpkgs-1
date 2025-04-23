From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.6.1 -> 2.7.0
Date: Wed, 23 Apr 2025 13:40:01 +0000
Message-ID: <400523.c2824346643@nixpkgs.nixlore.dev>
In-Reply-To: <400523@nixpkgs.nixlore.dev>
References: <400523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400523#issuecomment-2824346643
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ohh, that's not good :-D I tried to reproduce it via
> 
> ```
> nix-build -A python3Packages.pyopencl
> ```
> 
> But on my machine (x86_64, linux) no segfault occurs. Would you have additional information for me, how I can reproduce this?

I can reproduce it consistently :/
