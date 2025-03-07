From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Fri, 07 Mar 2025 02:57:54 +0000
Message-ID: <387750.rc1984374380@nixpkgs.nixlore.dev>
In-Reply-To: <387750.patch.213e90413c02@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev> <387750.patch.213e90413c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#discussion_r1984374380
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Pixel™ phone flashing GUI utility with features";
> +    homepage = "https://github.com/badabing2005/PixelFlasher";
> +    changelog = "https://github.com/badabing2005/PixelFlasher/releases/tag/v7.11.0.0";

```suggestion
    changelog = "https://github.com/badabing2005/PixelFlasher/releases/tag/v${version}";
```
