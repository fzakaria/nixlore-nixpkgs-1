From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays have incorrect `stdenv.hostPlatform` starting in NixOS 24.05
Date: Tue, 13 Aug 2024 00:25:32 +0000
Message-ID: <325318.c2285121400@nixpkgs.nixlore.dev>
In-Reply-To: <325318@nixpkgs.nixlore.dev>
References: <325318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325318#issuecomment-2285121400
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had exact this error when doing nixos test on "nothing" (test is just "echo 42" service). Have run nix flake update and error gone.
