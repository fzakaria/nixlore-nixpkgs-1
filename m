From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Fri, 06 Jun 2025 13:56:05 +0000
Message-ID: <413657.rc2132250004@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2132250004
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +    passthru.updateScript = ./update.sh;
> +
> +    meta = {
> +      homepage = "https://expo.dev/orbit";
> +      description = "Accelerate your development workflow with one-click build launches and simulator management from your menu bar ";
> +      changelog = "https://github.com/expo/orbit/releases/tag/expo-orbit-v${version}";
> +      sourceProvenance = with lib.sourceTypes; [binaryNativeCode];

Needs to be reformatted via `nixfmt-rfc-style`, which puts spaces in between brackets
```suggestion
      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
