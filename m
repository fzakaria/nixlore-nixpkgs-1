From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Mon, 17 Mar 2025 17:33:26 +0000
Message-ID: <387750.rc1999305889@nixpkgs.nixlore.dev>
In-Reply-To: <387750.rc1999300272@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev> <387750.rc1999300272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#discussion_r1999305889
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-1h0rHiYi3buLZjWFjJoTDWckeEBtZwFVRNscS3wsD3o=";
> +  };
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "PixelFlasher";
> +      exec = "${pname}";

thanks, fixed!
