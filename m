From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 11 Dec 2024 05:40:09 +0000
Message-ID: <347222.c2533687056@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2533687056
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there would be no binary cache (Cachix or otherwise) unless someone makes a cache and pushes artifacts to it.

Shameless plug but you can use my flake [youwen5/zen-browser-flake](https://github.com/youwen5/zen-browser-flake) to run Zen Browser on `x86_64-linux` and `aarch64-linux`. It fetches, patches, and wraps the upstream binaries released by Zen Browser to run on NixOS, so it won't use up a ton of resources compiling from source. Also, I configured GitHub Actions to automatically keep it up to date with the latest upstream Zen releases.
