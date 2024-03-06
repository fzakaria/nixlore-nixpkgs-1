From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photonvision: init at 2024.2.3
Date: Wed, 06 Mar 2024 12:30:44 +0000
Message-ID: <286685.rc1514387573@nixpkgs.nixlore.dev>
In-Reply-To: <286685.rc1508825819@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev> <286685.rc1508825819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685#discussion_r1514387573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photonvision/package.nix b/pkgs/by-name/ph/photonvision/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +, nixosTests
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "photonvision";
> +  version = "2024.2.3";
> +
> +  src = lib.getAttr stdenv.hostPlatform.system {

I mean something like https://github.com/NixOS/nixpkgs/blob/f7f0117701551541c90db9be172e748bdf241b5a/pkgs/applications/audio/touchosc/default.nix#L54
