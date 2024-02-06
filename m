From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] winePackages{unstable,staging}: 9.0 -> 9.2, cleanup
Date: Tue, 06 Feb 2024 01:14:38 +0000
Message-ID: <286580.c1928597945@nixpkgs.nixlore.dev>
In-Reply-To: <286580@nixpkgs.nixlore.dev>
References: <286580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286580#issuecomment-1928597945
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Running nixpkgs-review on Darwin now.

I’m working on rewriting `overrideSDK` on Darwin. Once that’s merged, it should let me remove some of the workarounds and drop the Metal-compatibility patches. I also have patches for MetalD3D, but that depends on the `overrideSDK` update.
