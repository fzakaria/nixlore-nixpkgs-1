From: "anders130" <anders130@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMDGPU: Weired performance/hanging problem (0.5fps on desktop) since nixos-unstable 1816249
Date: Sun, 22 Jun 2025 21:34:24 +0000
Message-ID: <418454.c2994465276@nixpkgs.nixlore.dev>
In-Reply-To: <418454@nixpkgs.nixlore.dev>
References: <418454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418454#issuecomment-2994465276
X-GitHub-Login: anders130
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the same problem on my computer (AMD Radeon RX 7900 XT) after the update to Linux Kernel 6.15.x. For now I reverted to use 6.14.x which makes the plymouth animation run smooth again.
Hope, this helps someone.
