From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2023.07.02 -> 2024.01
Date: Sat, 09 Mar 2024 08:14:35 +0000
Message-ID: <292757.c1986790293@nixpkgs.nixlore.dev>
In-Reply-To: <292757@nixpkgs.nixlore.dev>
References: <292757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292757#issuecomment-1986790293
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I'm that case, for https://github.com/NixOS/nixpkgs/pull/292757#issuecomment-1977833709 U-Boot is probably not to blame.

I'd say let's merge this. This is staging, in NixOS unstable, if there's any regressions in U-Boot, upstream will run into them too, and we got plenty of time until the next NixOS release to backport them.
