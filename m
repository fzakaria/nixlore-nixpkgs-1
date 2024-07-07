From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: fix `gcc-14` build by syncing `cava` version
Date: Sun, 07 Jul 2024 16:43:16 +0000
Message-ID: <325216.c2212504792@nixpkgs.nixlore.dev>
In-Reply-To: <325216@nixpkgs.nixlore.dev>
References: <325216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325216#issuecomment-2212504792
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's slightly different repository: [LukashonakV/cava@0.10.1...0.10.2](https://github.com/LukashonakV/cava/compare/0.10.1...0.10.2)
> 

Yes, we use a different fork in waybar. That’s why it’s an internal derivation. This hash change matches our upstream definition in our flake. I’m unable to test atm though.
