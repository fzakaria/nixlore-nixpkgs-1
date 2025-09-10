From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Wed, 10 Sep 2025 02:33:38 +0000
Message-ID: <422792.c3272980844@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3272980844
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This appears to have broken CLI integration for me...
> 
> I am on Hyprland and using NVIDIA.

I'm Hyprland with AMD and it's working for me. I get a `1Password Access Requested` message for `kitty` which I authorize through `hyprpolkitagent` and then it works. Are you using the upstream hyprland flake? the nixpkgs hyprland package?
