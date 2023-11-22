From: "pinn3" <pinn3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RediSearch
Date: Wed, 22 Nov 2023 17:55:26 +0000
Message-ID: <269105.c1823231274@nixpkgs.nixlore.dev>
In-Reply-To: <269105@nixpkgs.nixlore.dev>
References: <269105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269105#issuecomment-1823231274
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is sandboxed, so it cannot download anything from the internet. From what I could find, most packages in nixpkgs that use CMake's FetchContent functionality are patched to point towards the Nix store. Example:

https://github.com/NixOS/nixpkgs/blob/36d2c4f0e29217eff99d58c9cde9df6ba4570cb7/pkgs/development/python-modules/blspy/default.nix#L27
