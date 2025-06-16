From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbkvm: 0.2.0 -> 0.3.0
Date: Mon, 16 Jun 2025 20:46:29 +0000
Message-ID: <417085.rc2150849963@nixpkgs.nixlore.dev>
In-Reply-To: <417085.rc2150827313@nixpkgs.nixlore.dev>
References: <417085@nixpkgs.nixlore.dev> <417085.rc2150827313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417085#discussion_r2150849963
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbkvm/package.nix b/pkgs/by-name/us/usbkvm/package.nix
> @@ -1,50 +1,75 @@
> [...]
> +    hash = "sha256-urexPODXU69QfSRHtJVpoDx/6mbPcv6EQ3mR0VRHNiY=";
> +  };
> +
> +  metaCommon = {
> +    homepage = "https://github.com/carrotIndustries/usbkvm";
> +    description = "Open-source USB KVM (Keyboard, Video and Mouse) adapter";
> +    changelog = "https://github.com/carrotIndustries/usbkvm/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Plus;

In addition, the `description`, `homepage`, and `changelog` fields don't really apply to this library either.
