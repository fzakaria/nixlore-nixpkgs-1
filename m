From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: build from source
Date: Thu, 10 Apr 2025 22:44:15 +0000
Message-ID: <397639.c2795330586@nixpkgs.nixlore.dev>
In-Reply-To: <397639@nixpkgs.nixlore.dev>
References: <397639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397639#issuecomment-2795330586
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a big deal. If you want, you could see if [`env.CI = 1;`](https://github.com/NixOS/nixpkgs/blob/aaec6763f479befa04b25035fee395e2ada9d88b/pkgs/by-name/af/affine/package.nix#L64-L65) affects the installation behavior in any platform-dependent way.

I recall there being [a lot of things I had to disable](https://github.com/NixOS/nixpkgs/issues/298748#issuecomment-2150250484) when I first tried getting this to build on nix from source.
