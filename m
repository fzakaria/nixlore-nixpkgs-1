From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelorama: 0.11.4 -> 1.0.1
Date: Sun, 11 Aug 2024 16:41:02 +0000
Message-ID: <330914.rc1713020929@nixpkgs.nixlore.dev>
In-Reply-To: <330914.patch.9a8324dc235a@nixpkgs.nixlore.dev>
References: <330914@nixpkgs.nixlore.dev> <330914.patch.9a8324dc235a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330914#discussion_r1713020929
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelorama/package.nix b/pkgs/by-name/pi/pixelorama/package.nix
> @@ -1,64 +1,73 @@
> [...]
> -, libXcursor
> -, libXi
> -, libXinerama
> -, libXrandr
> -, libXrender
> -, nix-update-script
> -, udev
> +{

I don't understand why `nix-update-script, udev` is separate.
I would favor alphabetical order here. While there isn't consensus on this, alphabetical order is objective.
