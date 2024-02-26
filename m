From: "ljuzig" <ljuzig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Mon, 26 Feb 2024 23:36:48 +0000
Message-ID: <284085.c1965520677@nixpkgs.nixlore.dev>
In-Reply-To: <284085@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#issuecomment-1965520677
X-GitHub-Login: ljuzig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys, awesome job! I tested it on my local nixpkgs, everything worked smoothly and I was also able to install version 121 by modifying the nix with no issue. However, there is something that seems to have been not taken into account. The author deprecated the old release system introducing a multi-flavor build depending on the compatibility of the cpu instruction sets. From now on there will be builds for SSE3 (like the previous ones), and two more compatibility builds for older processors, namely AVX2 and AVX. Perhaps this should be taken into consideration as of now? For instance, if the flavor were to be included in the package name like thorium-browser-sse3 (which should be v120 release contained in the pr).
