From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Tue, 20 Aug 2024 18:58:53 +0000
Message-ID: <284085.rc1723828407@nixpkgs.nixlore.dev>
In-Reply-To: <284085.patch.ea8378fb8e5c@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev> <284085.patch.ea8378fb8e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#discussion_r1723828407
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium-browser/package.nix b/pkgs/by-name/th/thorium-browser/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +  pciutils,
> +  pipewire,
> +  qt6,
> +  speechd,
> +  systemd,
> +  udev,
> +  _7zz,
> +  vaapiVdpau,

I guess this should be `libva-vdpau-driver` instead?
