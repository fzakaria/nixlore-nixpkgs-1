From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Tue, 10 Jun 2025 13:36:43 +0000
Message-ID: <415566.c2959297071@nixpkgs.nixlore.dev>
In-Reply-To: <415566@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#issuecomment-2959297071
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Intel mac users can become x86_64-linux users by then 😼

Yes, I think that’s probably the best path forward for the hardware. Though I expect that MacPorts will continue building software throughout the support lifetime of macOS 26, if we drop the platform sooner than that; not so sure about Homebrew.

@sikmir I believe https://github.com/NixOS/nixos-hardware/tree/master/apple/t2 should work to run NixOS to run on your machine? But it’ll be a year and a half before the earliest Nixpkgs release I’d expect to lack support, anyway.
