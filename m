From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Fri, 22 Nov 2024 22:09:06 +0000
Message-ID: <309327.rc1854784890@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc1853479785@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc1853479785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1854784890
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  phome = "$out/lib/${pname}";
> +  nfd = lua51Packages.nfd;
> +in
> +buildDotnetModule rec {
> +  inherit pname;
> +
> +  # FIXME: I made up this version number.
> +  version = "24.07.06.02";

I as co-maintainer already wrote an update script that can figure out the version number automatically using Azure API and sent that to Petingoso. This will be fixed.
