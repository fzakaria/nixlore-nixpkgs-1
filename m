From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Fri, 11 Jul 2025 10:23:50 +0000
Message-ID: <264454.c3061689720@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-3061689720
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Exeteres Yeah I only got it working with devmode turned on, I should've mentioned that. 

> There is also an interesting thing called NixOS ... where the binary files have no stable path. My point is that we also have to add something like [rules](https://search.nixos.org/options?channel=unstable&show=services.opensnitch.rules&from=0&size=50&sort=relevance&type=packages&query=opensnitch) property to configure the rules for NixOS-managed binaries.

We should probably point this out to the developers as they're trying to add support for more Linux distributions.
