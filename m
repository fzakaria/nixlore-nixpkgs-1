From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth-blahaj-theme: init at 1.0.0
Date: Sat, 02 Nov 2024 12:29:20 +0000
Message-ID: <348061.rc1826560815@nixpkgs.nixlore.dev>
In-Reply-To: <348061.rc1825700843@nixpkgs.nixlore.dev>
References: <348061@nixpkgs.nixlore.dev> <348061.rc1825700843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348061#discussion_r1826560815
X-GitHub-Login: FliegendeWurst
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

Then it is better to use the release build :)
