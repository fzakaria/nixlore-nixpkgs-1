From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed-odyssey-materials-helper: init at 2.156
Date: Thu, 27 Mar 2025 16:59:51 +0000
Message-ID: <389035.c2758784488@nixpkgs.nixlore.dev>
In-Reply-To: <389035@nixpkgs.nixlore.dev>
References: <389035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389035#issuecomment-2758784488
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tested it by adding it into my system packages (both with my actual nixos install and a build-vm one) and the URL scheme works just fine.

I think this problem is caused by testing it with just `nix-env -i ./result` (which is how I tried to test it first). In fact, I can also replicate this with the freetube package. Adding it to my environment with nix-env adds the desktop file but the freetube: URL scheme doesn't work in Firefox. But if I add it to my system packages, it does work. It looks like nix-env doesn't do something that is required for this.
