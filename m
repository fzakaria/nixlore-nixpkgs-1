From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbkvm: 0.2.0 -> 0.3.0
Date: Mon, 16 Jun 2025 21:30:02 +0000
Message-ID: <417085.rc2150923215@nixpkgs.nixlore.dev>
In-Reply-To: <417085.patch.74e4428092a5@nixpkgs.nixlore.dev>
References: <417085@nixpkgs.nixlore.dev> <417085.patch.74e4428092a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417085#discussion_r2150923215
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbkvm/package.nix b/pkgs/by-name/us/usbkvm/package.nix
> @@ -94,7 +103,7 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/carrotIndustries/usbkvm";
>      description = "Open-source USB KVM (Keyboard, Video and Mouse) adapter";
>      changelog = "https://github.com/carrotIndustries/usbkvm/releases/tag/v${version}";
> -    license = lib.licenses.gpl3;
> +    license = lib.licenses.gpl3Plus;

I received clarification from @carrotIndustries that they want `GPL-v3.0` (not `GPL-v3.0+`) to apply here, and they will update the repository accordingly. Can you change this back, please? Sorry about the back-and-forth.
