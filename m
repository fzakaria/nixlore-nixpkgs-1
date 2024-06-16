From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sun, 16 Jun 2024 14:37:55 +0000
Message-ID: <319865.rc1641884885@nixpkgs.nixlore.dev>
In-Reply-To: <319865.rc1641884388@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.rc1641884388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1641884885
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,45 @@
> [...]
> +in {
> +  options.hardware.amdgpu = {
> +    legacySupport.enable = lib.mkEnableOption ''
> +      support for old AMD graphics cards, this uses `amdgpu`
> +      instead of `radeonsi` driver for Southern Islands (Radeon HD 7000)
> +      series and Sea Islands (Radeon HD 8000) series cards.
> +      Note: this removes support for analog video output graphics cards,
> +      which is only available in `radeonsi` driver

Thanks for the feedback, I'm out of city right now, will get to these as soon as I can! Or you can push as a commiter :)
