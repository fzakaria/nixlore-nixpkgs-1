From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Thu, 06 Feb 2025 09:03:56 +0000
Message-ID: <269005.c2639214586@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#issuecomment-2639214586
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing due to inactivity. Progress on copy/move can be accomplished with [`rsync`](https://search.nixos.org/packages?channel=unstable&show=rsync), which should be more reliable for critical file operations. It's also [included by default](https://search.nixos.org/options?channel=unstable&show=environment.defaultPackages) in NixOS.
