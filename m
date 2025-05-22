From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: remove linux.dev references
Date: Thu, 22 May 2025 03:19:23 +0000
Message-ID: <391352.c2899780397@nixpkgs.nixlore.dev>
In-Reply-To: <391352@nixpkgs.nixlore.dev>
References: <391352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391352#issuecomment-2899780397
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it's a fairly small codebase: https://github.com/evilsocket/opensnitch/tree/master/ebpf_prog

If you know what you're looking for (which I don't) it's probably easy to find. All I noticed were the extra includes in the Makefile which haven't changed in 2 years.
