From: "aldenparker" <aldenparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberchef: Add binary and desktop item
Date: Fri, 13 Jun 2025 13:04:03 +0000
Message-ID: <416329.rc2145050586@nixpkgs.nixlore.dev>
In-Reply-To: <416329.rc2144404214@nixpkgs.nixlore.dev>
References: <416329@nixpkgs.nixlore.dev> <416329.rc2144404214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416329#discussion_r2145050586
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyberchef/package.nix b/pkgs/by-name/cy/cyberchef/package.nix
> @@ -1,30 +1,66 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> -  pname = "cyberchef";
> +let
> +  icon = fetchurl {
> +    url = "https://raw.githubusercontent.com/gchq/CyberChef/c57556f49f723863b9be15668fd240672cd15b09/src/web/static/images/cyberchef-512x512.png";
> +    hash = "sha256-Lg9JbVHhdILdrRtxYFWSv9HNJUx98JOaTbs+IbS1eO0=";
> +  };

Yes it is in the full archive for the repo, but not the release variant that we are downloading. https://github.com/gchq/CyberChef/releases/download/v10.19.4/Cyberchef_v10.19.4.zip
