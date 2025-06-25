From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave: fix vulkan support
Date: Wed, 25 Jun 2025 01:27:58 +0000
Message-ID: <378184.c3002307088@nixpkgs.nixlore.dev>
In-Reply-To: <378184@nixpkgs.nixlore.dev>
References: <378184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378184#issuecomment-3002307088
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://issues.chromium.org/issues/41392107

The upstream Chromium issue seems to be having some movement on this.

As far as tests go, sadly I can't provide much new information as I'm running on Intel.

I do think posting either a boilerplate `applyPatches` or `overlay` blurb people can drop into their flake.nix / configuration.nix will dramatically increase the amount of people who will test this.
