From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Mon, 21 Oct 2024 18:25:48 +0000
Message-ID: <344174.c2427424233@nixpkgs.nixlore.dev>
In-Reply-To: <344174@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174#issuecomment-2427424233
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a git bisect session, I found this broke my x11 graphical session (kde plasma6), due to adding "nvidia" to the service.xserver.videoDrivers.

I never messed with nvidia settings till recently with `hardware.nvidia.open = false` and I have been using what came with the initial configuration.nix. i.e. default of `[ "modesetting" "fbdev" ]`.

So for some people this could be a breaking change, so mention this on [this thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable)?
