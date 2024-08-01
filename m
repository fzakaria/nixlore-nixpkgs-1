From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 20:47:24 +0000
Message-ID: <331355.rc1700825387@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1700781567@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1700781567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1700825387
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,26 +1,21 @@
> [...]
> -, libICE
> -, libSM
> -, libX11
> -, nexusmods-app
> -, runCommand
> -, enableUnfree ? false # Set to true to support RAR format mods
> +{
> +  lib,

I agree `pname` should be last, which is why I didn't mention it. It is a minor point, but having to read through a big list of parameters when I could just scan it alphabetically is tedious.
