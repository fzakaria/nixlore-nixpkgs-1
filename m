From: "miampf" <miampf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth-blahaj-theme: init at 1.0.0
Date: Sat, 02 Nov 2024 11:06:07 +0000
Message-ID: <348061.rc1826547892@nixpkgs.nixlore.dev>
In-Reply-To: <348061.rc1825700843@nixpkgs.nixlore.dev>
References: <348061@nixpkgs.nixlore.dev> <348061.rc1825700843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348061#discussion_r1826547892
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix b/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ...
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "plymouth-blahaj-theme";
> +  version = "1.0.0";
> +
> +  src = fetchurl {

Hi, thanks for your review :)
The release tarball only contains the necessary files to install the plymouth theme. It basically only is the `blåhaj` directory of the git repository. I chose this approach as I wanted to prevent the unnecessary download of stuff like the blender file or the `frames` directory.
