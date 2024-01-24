From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable nvidia gpu support
Date: Wed, 24 Jan 2024 15:10:58 +0000
Message-ID: <283509.c1908328645@nixpkgs.nixlore.dev>
In-Reply-To: <283509@nixpkgs.nixlore.dev>
References: <283509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283509#issuecomment-1908328645
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 283509 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
