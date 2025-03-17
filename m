From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Mon, 17 Mar 2025 17:29:46 +0000
Message-ID: <387750.rc1999300272@nixpkgs.nixlore.dev>
In-Reply-To: <387750.patch.213e90413c02@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev> <387750.patch.213e90413c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#discussion_r1999300272
X-GitHub-Login: GaetanLepage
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

```suggestion
      exec = "pixelflasher";
```
Last nit! (avoid using `pname` in the derivation).
