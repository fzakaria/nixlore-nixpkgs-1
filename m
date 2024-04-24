From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 24 Apr 2024 12:09:50 +0000
Message-ID: <268378.rc1577775402@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1500541587@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1500541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1577775402
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix

Definitely in favour. [Merging it into nixified-ai](https://github.com/nixified-ai/flake/pull/94) is mostly a matter of restructuring so that `nix run`ning it makes sense (which it doesn't atm since you add models and such via the module). I'm experimenting with parameterising the configuration with models and all by making it a flake input that can be overridden with a flake template that can be easily customised.
