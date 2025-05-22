From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: remove linux.dev references
Date: Thu, 22 May 2025 03:07:41 +0000
Message-ID: <391352.c2899767791@nixpkgs.nixlore.dev>
In-Reply-To: <391352@nixpkgs.nixlore.dev>
References: <391352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391352#issuecomment-2899767791
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, and that's just what you said 2 months ago, so how do you propose doing so? I'm not a C programmer, I gave a best effort 
to at least list out what those references are.

By the way, I just want to remind that this is a 4000x closure size decrease over a dependency on some header files that I hope you can agree would never make sense to be there at runtime.
