From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoind 27.0 fails during build/install on aarch64-darwin
Date: Mon, 22 Apr 2024 22:40:03 +0000
Message-ID: <305909.c2071068244@nixpkgs.nixlore.dev>
In-Reply-To: <305909@nixpkgs.nixlore.dev>
References: <305909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305909#issuecomment-2071068244
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @prusnak 

On the same system that I encountered the error on, I checkout out the `master` branch with your fix and then ran:
```
nix profile install .#bitcoind
```
The installation worked and `bitcoind` is runnable. I'll be doing more testing later today/tomorrow.
