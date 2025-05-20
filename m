From: "edouard-lopez" <edouard-lopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fishPlugins.pure
Date: Tue, 20 May 2025 15:37:02 +0000
Message-ID: <393104.c2894913179@nixpkgs.nixlore.dev>
In-Reply-To: <393104@nixpkgs.nixlore.dev>
References: <393104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393104#issuecomment-2894913179
X-GitHub-Login: edouard-lopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you kindly give me some ways to improve the way I test pure on NixOS? 

The current CI is broken due until you update the package nixpkgs.fishPlugins. And that would probably happen again, and I would like to run the test against master branch.

* [Dockerfile](https://github.com/pure-fish/pure/blob/4fe22d5bbbb704b4077b11d9dd9d3c5d07484495/docker/nix.Dockerfile)
* [Nixos job](https://github.com/pure-fish/pure/blob/4fe22d5bbbb704b4077b11d9dd9d3c5d07484495/.github/workflows/nixos.yml)
