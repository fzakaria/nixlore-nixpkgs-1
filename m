From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 6.12.7 -> 6.14.7
Date: Tue, 25 Mar 2025 02:13:11 +0000
Message-ID: <382201.c2749868136@nixpkgs.nixlore.dev>
In-Reply-To: <382201@nixpkgs.nixlore.dev>
References: <382201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382201#issuecomment-2749868136
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we upgrade to 6.14 directly?

It includes this patch which fixes a quite nasty bug which breaks using glibc with C++ code:

https://patchwork.kernel.org/project/linux-hardening/patch/20241218145758.701008-1-aleksander.lobakin@intel.com/
